import 'package:flutter/services.dart';
import 'package:latlong2/latlong.dart';

import 'geocode.dart';

const _channel = MethodChannel('easypost/geocoder');
final Map<String, LatLng> _cache = {};

/// The part of an address that says where it is. Leaves out the name, company,
/// phone, email and flat, none of which help to place it.
String? mappableAddress(Object? address) {
  if (address is! Map) return null;
  String part(String k) => (address[k] ?? '').toString().trim();
  if (part('street1').isEmpty || Geocoder.countryCode(part('country')) == null) {
    return null;
  }
  return ['street1', 'city', 'state', 'zip', 'country']
      .map(part)
      .where((p) => p.isNotEmpty)
      .join(', ');
}

/// Where [address] is, from the phone's own geocoder: Apple's on iPhone,
/// Google's on Android. Null when it finds nothing better than a town, or
/// something in another country.
Future<LatLng?> locateAddress(Object? address) async {
  final text = mappableAddress(address);
  if (text == null) return null;
  final known = _cache[text];
  if (known != null) return known;
  try {
    final r = await _channel
        .invokeMapMethod<String, dynamic>('locate', text)
        .timeout(const Duration(seconds: 8));
    if (r == null) return null;
    final country = Geocoder.countryCode((address as Map)['country'].toString());
    if (r['country'].toString().toLowerCase() != country) return null;
    final at = LatLng(
        (r['lat'] as num).toDouble(), (r['lon'] as num).toDouble());
    return _cache[text] = at;
  } catch (_) {
    // No geocoder on this device or no answer: the scan's own place is used.
    return null;
  }
}
