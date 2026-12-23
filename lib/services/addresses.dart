import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'easypost_api.dart';

class SavedAddress {
  final String id;
  final String mode;
  final String? label;
  final String? name;
  final String? street1;
  final String? city;
  final String? state;
  final String? zip;
  final String? country;
  final bool verified;

  const SavedAddress({
    required this.id,
    required this.mode,
    this.label,
    this.name,
    this.street1,
    this.city,
    this.state,
    this.zip,
    this.country,
    this.verified = false,
  });

  Map<String, String> get asFields => {
        'name': name ?? '',
        'street1': street1 ?? '',
        'city': city ?? '',
        'state': state ?? '',
        'zip': zip ?? '',
        'country': country ?? '',
      };

  String get choiceLabel {
    final place = [city, country].where((s) => (s ?? '').trim().isNotEmpty).join(', ');
    final who = (label ?? name ?? '').trim();
    if (who.isNotEmpty && place.isNotEmpty) return '$who · $place';
    if (who.isNotEmpty) return who;
    return place.isNotEmpty ? place : id;
  }

  factory SavedAddress.fromJson(Map<String, dynamic> m) => SavedAddress(
        id: (m['id'] ?? '').toString(),
        mode: (m['mode'] ?? '').toString(),
        label: m['label'] as String?,
        name: m['name'] as String?,
        street1: m['street1'] as String?,
        city: m['city'] as String?,
        state: m['state'] as String?,
        zip: m['zip'] as String?,
        country: m['country'] as String?,
        verified: m['verified'] == true,
      );

  factory SavedAddress.fromEasyPost(Map<String, dynamic> m, {required String mode}) =>
      SavedAddress(
        id: (m['id'] ?? '').toString(),
        mode: mode,
        name: m['name'] as String?,
        street1: m['street1'] as String?,
        city: m['city'] as String?,
        state: m['state'] as String?,
        zip: m['zip'] as String?,
        country: m['country'] as String?,
        verified: deliveryVerified(m),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'mode': mode,
        'label': label,
        'name': name,
        'street1': street1,
        'city': city,
        'state': state,
        'zip': zip,
        'country': country,
        'verified': verified,
      };

  SavedAddress copyWith({String? label, bool? verified}) => SavedAddress(
        id: id,
        mode: mode,
        label: label ?? this.label,
        name: name,
        street1: street1,
        city: city,
        state: state,
        zip: zip,
        country: country,
        verified: verified ?? this.verified,
      );
}

class AddressVerificationException implements Exception {
  final List<String> messages;
  final Map<String, dynamic> address;
  AddressVerificationException(this.messages, this.address);

  @override
  String toString() =>
      messages.isEmpty ? 'Address could not be verified.' : messages.join('; ');
}

/// EasyPost only counts an address as deliverable when delivery.success is
/// explicitly true. No verification object is "we did not check", not "ok".
bool deliveryVerified(Map<String, dynamic> address) {
  final verifications = address['verifications'];
  if (verifications is! Map) return false;
  final delivery = verifications['delivery'];
  if (delivery is! Map) return false;
  return delivery['success'] == true;
}

List<String> deliveryMessages(Map<String, dynamic> address) {
  final verifications = address['verifications'];
  if (verifications is! Map) return const [];
  final delivery = verifications['delivery'];
  if (delivery is! Map) return const [];
  final errors = delivery['errors'];
  if (errors is! List) return const [];
  return [
    for (final e in errors)
      if (e is Map)
        [
          (e['message'] ?? 'Unknown verification error').toString(),
          if (e['suggestion'] != null) '(${e['suggestion']})',
        ].join(' ')
  ];
}

Future<Map<String, dynamic>> verifyAddress(
  EasyPostApi api,
  Map<String, String> fields,
) async {
  final body = await api.post('/addresses', {
    'address': {
      for (final e in fields.entries)
        if (e.value.trim().isNotEmpty) e.key: e.value.trim(),
    },
    'verify': true,
  });
  if (!deliveryVerified(body)) {
    throw AddressVerificationException(deliveryMessages(body), body);
  }
  return body;
}

/// Local address book, one list per EasyPost mode. Desktop uses SQLite;
/// the tablet keeps JSON in shared_preferences.
class AddressBookStore {
  AddressBookStore({Future<SharedPreferences> Function()? prefs})
      : _prefs = prefs ?? SharedPreferences.getInstance;

  final Future<SharedPreferences> Function() _prefs;

  String _key(String mode) => 'address_book_$mode';

  Future<List<SavedAddress>> list(String mode) async {
    final raw = (await _prefs()).getString(_key(mode));
    if (raw == null || raw.isEmpty) return const [];
    final decoded = jsonDecode(raw);
    if (decoded is! List) return const [];
    return [
      for (final row in decoded)
        if (row is Map<String, dynamic>) SavedAddress.fromJson(row)
        else if (row is Map) SavedAddress.fromJson(Map<String, dynamic>.from(row)),
    ];
  }

  Future<void> save(String mode, SavedAddress address) async {
    final current = [...await list(mode)]
      ..removeWhere((a) => a.id == address.id)
      ..insert(0, address);
    await (await _prefs()).setString(
      _key(mode),
      jsonEncode(current.map((a) => a.toJson()).toList()),
    );
  }

  Future<void> delete(String mode, String id) async {
    final current = [...await list(mode)]..removeWhere((a) => a.id == id);
    await (await _prefs()).setString(
      _key(mode),
      jsonEncode(current.map((a) => a.toJson()).toList()),
    );
  }
}
