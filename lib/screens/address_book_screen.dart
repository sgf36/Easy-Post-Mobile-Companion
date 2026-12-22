import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/addresses.dart';
import '../services/easypost_api.dart';
import '../theme.dart';
import 'home_shell.dart';

class AddressBookScreen extends StatefulWidget {
  final AppNav nav;
  final EasyPostApi api;
  final AddressBookStore store;
  final String mode;

  const AddressBookScreen({
    super.key,
    required this.nav,
    required this.api,
    required this.store,
    required this.mode,
  });

  @override
  State<AddressBookScreen> createState() => _AddressBookScreenState();
}

class _AddressBookScreenState extends State<AddressBookScreen> {
  List<SavedAddress> _rows = const [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  Future<void> _reload() async {
    final rows = await widget.store.list(widget.mode);
    if (!mounted) return;
    setState(() {
      _rows = rows;
      _loading = false;
    });
  }

  Future<void> _edit({SavedAddress? existing}) async {
    final saved = await showDialog<SavedAddress>(
      context: context,
      builder: (ctx) => _AddressDialog(
        api: widget.api,
        mode: widget.mode,
        existing: existing,
      ),
    );
    if (saved == null) return;
    await widget.store.save(widget.mode, saved);
    await _reload();
  }

  Future<void> _delete(SavedAddress row) async {
    await widget.store.delete(widget.mode, row.id);
    await _reload();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return AppScaffold(
      nav: widget.nav,
      appBar: AppBar(title: Text(t.navAddressBook)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _edit(),
        child: const Icon(Icons.add),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _rows.isEmpty
              ? Center(child: Text(t.addressBookEmpty))
              : ListView.builder(
                  itemCount: _rows.length,
                  itemBuilder: (context, i) {
                    final a = _rows[i];
                    return ListTile(
                      title: Text(a.choiceLabel),
                      subtitle: Text([
                        a.street1,
                        a.city,
                        a.zip,
                        a.country,
                      ].where((s) => (s ?? '').trim().isNotEmpty).join(', ')),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (a.verified)
                            const Icon(Icons.verified, color: Brand.accent, size: 20),
                          IconButton(
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () => _delete(a),
                          ),
                        ],
                      ),
                      onTap: () => _edit(existing: a),
                    );
                  },
                ),
    );
  }
}

class _AddressDialog extends StatefulWidget {
  final EasyPostApi api;
  final String mode;
  final SavedAddress? existing;

  const _AddressDialog({
    required this.api,
    required this.mode,
    this.existing,
  });

  @override
  State<_AddressDialog> createState() => _AddressDialogState();
}

class _AddressDialogState extends State<_AddressDialog> {
  late final _label = TextEditingController(text: widget.existing?.label ?? '');
  late final _name = TextEditingController(text: widget.existing?.name ?? '');
  late final _street = TextEditingController(text: widget.existing?.street1 ?? '');
  late final _city = TextEditingController(text: widget.existing?.city ?? '');
  late final _state = TextEditingController(text: widget.existing?.state ?? '');
  late final _zip = TextEditingController(text: widget.existing?.zip ?? '');
  late final _country =
      TextEditingController(text: widget.existing?.country ?? 'GB');
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    for (final c in [_label, _name, _street, _city, _state, _zip, _country]) {
      c.dispose();
    }
    super.dispose();
  }

  Map<String, String> get _fields => {
        'name': _name.text.trim(),
        'street1': _street.text.trim(),
        'city': _city.text.trim(),
        'state': _state.text.trim(),
        'zip': _zip.text.trim(),
        'country': _country.text.trim().toUpperCase(),
      };

  SavedAddress _local({required bool verified, String? id}) => SavedAddress(
        id: id ??
            widget.existing?.id ??
            'local_${DateTime.now().millisecondsSinceEpoch}',
        mode: widget.mode,
        label: _label.text.trim().isEmpty ? null : _label.text.trim(),
        name: _name.text.trim().isEmpty ? null : _name.text.trim(),
        street1: _street.text.trim(),
        city: _city.text.trim(),
        state: _state.text.trim(),
        zip: _zip.text.trim(),
        country: _country.text.trim().toUpperCase(),
        verified: verified,
      );

  Future<void> _verifyAndSave() async {
    final t = AppLocalizations.of(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final body = await verifyAddress(widget.api, _fields);
      if (!mounted) return;
      Navigator.pop(
        context,
        SavedAddress.fromEasyPost(body, mode: widget.mode).copyWith(
          label: _label.text.trim().isEmpty ? null : _label.text.trim(),
        ),
      );
    } on AddressVerificationException catch (e) {
      if (!mounted) return;
      final anyway = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(t.addressBookVerifyFailed),
          content: Text(e.toString()),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(t.actionCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(t.addressBookSaveAnyway),
            ),
          ],
        ),
      );
      if (!mounted) return;
      if (anyway == true) {
        Navigator.pop(context, _local(verified: false));
      } else {
        setState(() => _error = e.toString());
      }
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
    return AlertDialog(
      title: Text(widget.existing == null ? t.addressBookAdd : t.addressBookSave),
      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _label,
                decoration: InputDecoration(labelText: t.addressBookLabel),
              ),
              TextField(
                controller: _name,
                decoration: InputDecoration(labelText: t.fieldName),
              ),
              TextField(
                controller: _street,
                decoration: InputDecoration(labelText: t.fieldStreet),
              ),
              TextField(
                controller: _city,
                decoration: InputDecoration(labelText: t.fieldCity),
              ),
              TextField(
                controller: _state,
                decoration: InputDecoration(labelText: t.fieldStateRegion),
              ),
              TextField(
                controller: _zip,
                decoration: InputDecoration(labelText: t.fieldPostcode),
              ),
              TextField(
                controller: _country,
                decoration: InputDecoration(labelText: t.fieldCountryIso),
              ),
              if (_error != null) ...[
                const SizedBox(height: 8),
                Text(_error!, style: const TextStyle(color: Colors.red)),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.pop(context),
          child: Text(t.actionCancel),
        ),
        FilledButton(
          onPressed: _busy ? null : _verifyAndSave,
          child: Text(t.addressBookVerify),
        ),
      ],
    );
  }
}
