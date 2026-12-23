import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/addresses.dart';
import '../services/customs.dart';
import '../services/easypost_api.dart';
import '../theme.dart';
import 'home_shell.dart';

class _BatchRow {
  final name = TextEditingController();
  final street = TextEditingController();
  final city = TextEditingController();
  final state = TextEditingController();
  final zip = TextEditingController();
  final country = TextEditingController(text: 'GB');
  final weight = TextEditingController(text: '8');

  void dispose() {
    for (final c in [name, street, city, state, zip, country, weight]) {
      c.dispose();
    }
  }

  Map<String, String> get toAddress => {
        'name': name.text.trim(),
        'street1': street.text.trim(),
        'city': city.text.trim(),
        'state': state.text.trim(),
        'zip': zip.text.trim(),
        'country': country.text.trim().toUpperCase(),
      };
}

class BatchScreen extends StatefulWidget {
  final AppNav nav;
  final EasyPostApi api;
  final AddressBookStore book;
  final String mode;

  const BatchScreen({
    super.key,
    required this.nav,
    required this.api,
    required this.book,
    required this.mode,
  });

  @override
  State<BatchScreen> createState() => _BatchScreenState();
}

class _BatchScreenState extends State<BatchScreen> {
  final _fromName = TextEditingController();
  final _fromStreet = TextEditingController();
  final _fromCity = TextEditingController();
  final _fromState = TextEditingController();
  final _fromZip = TextEditingController();
  final _fromCountry = TextEditingController(text: 'GB');
  final _signer = TextEditingController();
  final _desc = TextEditingController(text: 'Merchandise');
  final _value = TextEditingController(text: '10');
  final List<_BatchRow> _rows = [_BatchRow()];
  List<SavedAddress> _saved = const [];
  List<Map<String, dynamic>> _batches = const [];
  bool _busy = false;
  String? _error;
  Map<String, dynamic>? _created;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final saved = await widget.book.list(widget.mode);
    List<Map<String, dynamic>> batches = const [];
    try {
      batches = await widget.api.list('batches');
    } catch (_) {}
    if (!mounted) return;
    setState(() {
      _saved = saved;
      _batches = batches;
    });
  }

  @override
  void dispose() {
    for (final c in [
      _fromName, _fromStreet, _fromCity, _fromState, _fromZip, _fromCountry,
      _signer, _desc, _value,
    ]) {
      c.dispose();
    }
    for (final r in _rows) {
      r.dispose();
    }
    super.dispose();
  }

  Map<String, String> get _from => {
        'name': _fromName.text.trim(),
        'street1': _fromStreet.text.trim(),
        'city': _fromCity.text.trim(),
        'state': _fromState.text.trim(),
        'zip': _fromZip.text.trim(),
        'country': _fromCountry.text.trim().toUpperCase(),
      };

  bool get _anyInternational => _rows.any(
      (r) => isInternational(_from['country'], r.toAddress['country']));

  Future<void> _create() async {
    final t = AppLocalizations.of(context);
    setState(() {
      _busy = true;
      _error = null;
      _created = null;
    });
    try {
      Map<String, dynamic>? customs;
      if (_anyInternational) {
        customs = buildCustomsInfo(
          items: [
            customsItem(
              description: _desc.text.trim().isEmpty
                  ? 'Merchandise'
                  : _desc.text.trim(),
              quantity: 1,
              value: _value.text.trim().isEmpty ? '10' : _value.text.trim(),
              weightOz: double.tryParse(_rows.first.weight.text) ?? 8,
              originCountry: _from['country'] ?? 'GB',
              currency: currencyFor(_from['country']),
            ),
          ],
          customsSigner: _signer.text.trim(),
        );
      }
      final shipments = [
        for (final r in _rows)
          {
            'from_address': _from,
            'to_address': r.toAddress,
            'parcel': {
              'weight': double.tryParse(r.weight.text.trim()) ?? 8,
            },
            if (customs != null &&
                isInternational(_from['country'], r.toAddress['country']))
              'customs_info': customs,
          },
      ];
      final body = await widget.api.post('/batches', {
        'batch': {'shipments': shipments},
      });
      if (!mounted) return;
      setState(() => _created = body);
      await _load();
    } on ArgumentError catch (e) {
      if (!mounted) return;
      setState(() => _error = e.message == 'missing_signer_or_certify'
          ? t.customsNeedSigner
          : e.toString());
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _buy() async {
    final id = _created?['id']?.toString();
    if (id == null) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final body = await widget.api.post('/batches/$id/buy', const {});
      if (!mounted) return;
      setState(() => _created = body);
      await _load();
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _applyFrom(SavedAddress a) {
    _fromName.text = a.name ?? '';
    _fromStreet.text = a.street1 ?? '';
    _fromCity.text = a.city ?? '';
    _fromState.text = a.state ?? '';
    _fromZip.text = a.zip ?? '';
    _fromCountry.text = a.country ?? 'GB';
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return AppScaffold(
      nav: widget.nav,
      appBar: AppBar(title: Text(t.navBatch)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (_batches.isNotEmpty) ...[
            Text(t.batchExisting,
                style: const TextStyle(
                    fontWeight: FontWeight.w700, color: Brand.accent)),
            for (final b in _batches)
              ListTile(
                title: Text((b['id'] ?? '—').toString()),
                subtitle: Text(
                    '${b['state'] ?? ''} · ${b['num_shipments'] ?? ''} ${t.manifestShipmentPlural}'),
              ),
            const Divider(),
          ],
          Text(t.batchCreate,
              style: const TextStyle(
                  fontWeight: FontWeight.w700, color: Brand.accent)),
          if (_saved.isNotEmpty)
            DropdownButton<String>(
              hint: Text(t.batchFrom),
              isExpanded: true,
              items: [
                for (final a in _saved)
                  DropdownMenuItem(value: a.id, child: Text(a.choiceLabel)),
              ],
              onChanged: (id) {
                final a = _saved.where((x) => x.id == id);
                if (a.isNotEmpty) _applyFrom(a.first);
              },
            ),
          _field(_fromName, t.fieldName),
          _field(_fromStreet, t.fieldStreet),
          _field(_fromCity, t.fieldCity),
          _field(_fromZip, t.fieldPostcode),
          _field(_fromCountry, t.fieldCountryIso),
          const SizedBox(height: 12),
          for (var i = 0; i < _rows.length; i++) ...[
            Text('${t.createTo} ${i + 1}',
                style: const TextStyle(fontWeight: FontWeight.w600)),
            _field(_rows[i].name, t.fieldName),
            _field(_rows[i].street, t.fieldStreet),
            _field(_rows[i].city, t.fieldCity),
            _field(_rows[i].zip, t.fieldPostcode),
            _field(_rows[i].country, t.fieldCountryIso),
            _field(_rows[i].weight, t.fieldWeightOz),
            const SizedBox(height: 8),
          ],
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () => setState(() => _rows.add(_BatchRow())),
              icon: const Icon(Icons.add),
              label: Text(t.batchAddRow),
            ),
          ),
          if (_anyInternational) ...[
            Text(t.customsHeading,
                style: const TextStyle(
                    fontWeight: FontWeight.w700, color: Brand.accent)),
            Text(t.customsInternational,
                style: const TextStyle(color: Brand.muted)),
            _field(_desc, t.customsDescription),
            _field(_value, t.customsValue),
            _field(_signer, t.customsSigner),
          ],
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerLeft,
            child: FilledButton(
              onPressed: _busy ? null : _create,
              child: Text(t.batchCreate),
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: 8),
            Text(_error!, style: const TextStyle(color: Colors.red)),
          ],
          if (_created != null) ...[
            const SizedBox(height: 8),
            Text(t.batchCreated),
            Text('${_created!['id']} · ${_created!['state'] ?? ''}'),
            if ((_created!['state'] ?? '') != 'purchased')
              FilledButton(
                onPressed: _busy ? null : _buy,
                child: Text(t.batchBuy),
              ),
          ],
        ],
      ),
    );
  }

  Widget _field(TextEditingController c, String label) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: TextField(
          controller: c,
          decoration: InputDecoration(
            labelText: label,
            border: const OutlineInputBorder(),
          ),
        ),
      );
}
