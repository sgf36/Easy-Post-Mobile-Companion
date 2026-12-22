import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/app_localizations.dart';
import '../services/addresses.dart';
import '../services/customs.dart';
import '../services/easypost_api.dart';
import '../services/ep_credentials.dart';
import '../theme.dart';
import 'home_shell.dart';

/// Rate-shop and buy a label. Desktop: `create_shipment_view.py`.
class CreateShipmentScreen extends StatefulWidget {
  final AppNav nav;
  final EasyPostApi api;
  final EpCredentials creds;
  final AddressBookStore? book;

  const CreateShipmentScreen({
    super.key,
    required this.nav,
    required this.api,
    required this.creds,
    this.book,
  });

  @override
  State<CreateShipmentScreen> createState() => _CreateShipmentScreenState();
}

class _CreateShipmentScreenState extends State<CreateShipmentScreen> {
  final _fromName = TextEditingController();
  final _fromStreet = TextEditingController();
  final _fromCity = TextEditingController();
  final _fromState = TextEditingController();
  final _fromZip = TextEditingController();
  final _fromCountry = TextEditingController(text: 'GB');
  final _toName = TextEditingController();
  final _toStreet = TextEditingController();
  final _toCity = TextEditingController();
  final _toState = TextEditingController();
  final _toZip = TextEditingController();
  final _toCountry = TextEditingController(text: 'GB');
  final _weight = TextEditingController(text: '8');
  final _length = TextEditingController();
  final _width = TextEditingController();
  final _height = TextEditingController();
  final _customsDesc = TextEditingController(text: 'Merchandise');
  final _customsQty = TextEditingController(text: '1');
  final _customsValue = TextEditingController(text: '10');
  final _customsHs = TextEditingController();
  final _customsSigner = TextEditingController();
  final _customsOrigin = TextEditingController(text: 'GB');

  List<SavedAddress> _saved = const [];
  bool _busy = false;
  String? _error;
  Map<String, dynamic>? _shipment;
  String? _boughtUrl;

  bool get _international =>
      isInternational(_fromCountry.text, _toCountry.text);

  @override
  void initState() {
    super.initState();
    _loadBook();
    for (final c in [_fromCountry, _toCountry]) {
      c.addListener(() => setState(() {}));
    }
  }

  Future<void> _loadBook() async {
    final book = widget.book;
    if (book == null) return;
    final rows = await book.list(widget.creds.activeMode);
    if (!mounted) return;
    setState(() => _saved = rows);
  }

  @override
  void dispose() {
    for (final c in [
      _fromName, _fromStreet, _fromCity, _fromState, _fromZip, _fromCountry,
      _toName, _toStreet, _toCity, _toState, _toZip, _toCountry,
      _weight, _length, _width, _height,
      _customsDesc, _customsQty, _customsValue, _customsHs, _customsSigner,
      _customsOrigin,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  void _apply(SavedAddress a, {required bool from}) {
    final name = from ? _fromName : _toName;
    final street = from ? _fromStreet : _toStreet;
    final city = from ? _fromCity : _toCity;
    final state = from ? _fromState : _toState;
    final zip = from ? _fromZip : _toZip;
    final country = from ? _fromCountry : _toCountry;
    name.text = a.name ?? '';
    street.text = a.street1 ?? '';
    city.text = a.city ?? '';
    state.text = a.state ?? '';
    zip.text = a.zip ?? '';
    country.text = a.country ?? 'GB';
    setState(() {});
  }

  Map<String, String> _addr({
    required TextEditingController name,
    required TextEditingController street,
    required TextEditingController city,
    required TextEditingController state,
    required TextEditingController zip,
    required TextEditingController country,
  }) =>
      {
        'name': name.text.trim(),
        'street1': street.text.trim(),
        'city': city.text.trim(),
        'state': state.text.trim(),
        'zip': zip.text.trim(),
        'country': country.text.trim().toUpperCase(),
      };

  Future<void> _getRates() async {
    final t = AppLocalizations.of(context);
    final weight = double.tryParse(_weight.text.trim());
    if (weight == null || weight <= 0) {
      setState(() => _error = t.createNeedWeight);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _shipment = null;
      _boughtUrl = null;
    });
    try {
      final parcel = <String, dynamic>{'weight': weight};
      final l = double.tryParse(_length.text.trim());
      final w = double.tryParse(_width.text.trim());
      final h = double.tryParse(_height.text.trim());
      if (l != null && w != null && h != null) {
        parcel.addAll({'length': l, 'width': w, 'height': h});
      }
      final shipment = <String, dynamic>{
        'from_address': _addr(
          name: _fromName,
          street: _fromStreet,
          city: _fromCity,
          state: _fromState,
          zip: _fromZip,
          country: _fromCountry,
        ),
        'to_address': _addr(
          name: _toName,
          street: _toStreet,
          city: _toCity,
          state: _toState,
          zip: _toZip,
          country: _toCountry,
        ),
        'parcel': parcel,
      };
      if (_international) {
        final qty = int.tryParse(_customsQty.text.trim()) ?? 1;
        shipment['customs_info'] = buildCustomsInfo(
          items: [
            customsItem(
              description: _customsDesc.text.trim().isEmpty
                  ? 'Merchandise'
                  : _customsDesc.text.trim(),
              quantity: qty < 1 ? 1 : qty,
              value: _customsValue.text.trim().isEmpty
                  ? '10'
                  : _customsValue.text.trim(),
              weightOz: weight,
              originCountry: _customsOrigin.text.trim().isEmpty
                  ? _fromCountry.text.trim()
                  : _customsOrigin.text.trim(),
              currency: currencyFor(_fromCountry.text),
              hsTariffNumber: _customsHs.text.trim(),
            ),
          ],
          customsSigner: _customsSigner.text.trim(),
        );
      }
      final body = await widget.api.post('/shipments', {'shipment': shipment});
      if (!mounted) return;
      setState(() => _shipment = body);
    } on ArgumentError catch (e) {
      if (!mounted) return;
      setState(() => _error = e.message == 'missing_signer_or_certify'
          ? t.customsNeedSigner
          : e.message == 'no_customs_items'
              ? t.customsNeedItem
              : e.toString());
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _buy(Map<String, dynamic> rate) async {
    final t = AppLocalizations.of(context);
    final id = _shipment?['id']?.toString();
    if (id == null) return;
    if (widget.creds.isProduction) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(t.buyConfirmTitle),
          content: Text(t.buyConfirmBody),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(t.actionCancel)),
            FilledButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(t.buyLabel)),
          ],
        ),
      );
      if (ok != true) return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final bought = await widget.api.post('/shipments/$id/buy', {
        'rate': {'id': rate['id']},
      });
      final url = (bought['postage_label'] as Map?)?['label_url']?.toString();
      if (!mounted) return;
      setState(() {
        _shipment = bought;
        _boughtUrl = url;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    // Growable copy: `.cast` on `const []` is unmodifiable, and sort() throws.
    final rates = <Map<String, dynamic>>[
      for (final r in (_shipment?['rates'] as List? ?? const [])
          .whereType<Map>())
        Map<String, dynamic>.from(r),
    ];
    rates.sort((a, b) => (double.tryParse('${a['rate']}') ?? 0)
        .compareTo(double.tryParse('${b['rate']}') ?? 0));

    return AppScaffold(
      nav: widget.nav,
      appBar: AppBar(title: Text(t.navCreateShipment)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (widget.creds.isProduction)
            Material(
              color: const Color(0xFFFFF3CD),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(t.modeProductionBanner),
              ),
            ),
          _section(t.createFrom, [
            if (_saved.isNotEmpty) _picker(from: true),
            _row(_fromName, t.fieldName, _fromStreet, t.fieldStreet),
            _row(_fromCity, t.fieldCity, _fromState, t.fieldStateRegion),
            _row(_fromZip, t.fieldPostcode, _fromCountry, t.fieldCountryIso),
          ]),
          const SizedBox(height: 12),
          _section(t.createTo, [
            if (_saved.isNotEmpty) _picker(from: false),
            _row(_toName, t.fieldName, _toStreet, t.fieldStreet),
            _row(_toCity, t.fieldCity, _toState, t.fieldStateRegion),
            _row(_toZip, t.fieldPostcode, _toCountry, t.fieldCountryIso),
          ]),
          const SizedBox(height: 12),
          _section(t.createParcel, [
            _row(_weight, t.fieldWeightOz, _length, t.fieldLength),
            _row(_width, t.fieldWidth, _height, t.fieldHeight),
          ]),
          if (_international) ...[
            const SizedBox(height: 12),
            _section(t.customsHeading, [
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(t.customsInternational,
                    style: const TextStyle(color: Brand.muted)),
              ),
              _row(_customsDesc, t.customsDescription, _customsQty, t.customsQuantity),
              _row(_customsValue, t.customsValue, _customsHs, t.fieldHsTariff),
              _row(_customsSigner, t.customsSigner, _customsOrigin, t.fieldOriginCountry),
            ]),
          ],
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerLeft,
            child: FilledButton(
              onPressed: _busy ? null : _getRates,
              child: Text(t.getRates),
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: 12),
            Text(_error!, style: const TextStyle(color: Colors.red)),
          ],
          if (_boughtUrl != null) ...[
            const SizedBox(height: 12),
            Text(t.labelBought, style: const TextStyle(fontWeight: FontWeight.w600)),
            TextButton(
              onPressed: () => launchUrl(Uri.parse(_boughtUrl!)),
              child: Text(t.openLabel),
            ),
          ],
          if (rates.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(t.ratesHeading,
                style: const TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            for (final r in rates)
              ListTile(
                title: Text('${r['carrier']} ${r['service']}'),
                subtitle: Text(
                    '${r['rate']} ${r['currency'] ?? ''} · ${r['est_delivery_days'] ?? '—'} ${t.days}'),
                trailing: FilledButton(
                  onPressed: _busy ? null : () => _buy(r),
                  child: Text(t.buyLabel),
                ),
              ),
          ],
        ],
      ),
    );
  }

  Widget _picker({required bool from}) {
    final t = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: DropdownButton<String>(
        isExpanded: true,
        hint: Text(from ? t.addressBookPickFrom : t.addressBookPickTo),
        items: [
          for (final a in _saved)
            DropdownMenuItem(value: a.id, child: Text(a.choiceLabel)),
        ],
        onChanged: (id) {
          final match = _saved.where((a) => a.id == id);
          if (match.isEmpty) return;
          _apply(match.first, from: from);
        },
      ),
    );
  }

  Widget _section(String title, List<Widget> children) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title,
                style: const TextStyle(
                    fontWeight: FontWeight.w700, color: Brand.accent)),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _row(TextEditingController a, String la, TextEditingController b, String lb) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(
              child: TextField(
            controller: a,
            decoration:
                InputDecoration(labelText: la, border: const OutlineInputBorder()),
          )),
          const SizedBox(width: 8),
          Expanded(
              child: TextField(
            controller: b,
            decoration:
                InputDecoration(labelText: lb, border: const OutlineInputBorder()),
          )),
        ],
      ),
    );
  }
}
