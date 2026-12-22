import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/ep_credentials.dart';
import '../services/production_unlock.dart';
import 'home_shell.dart';

class SettingsScreen extends StatefulWidget {
  final AppNav nav;
  final EpCredentials creds;
  final EpCredentialStore store;
  final Future<void> Function(EpCredentials) onChanged;
  final Future<void> Function() onClearKeys;
  final ProductionUnlock unlock;

  const SettingsScreen({
    super.key,
    required this.nav,
    required this.creds,
    required this.store,
    required this.onChanged,
    required this.onClearKeys,
    required this.unlock,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late String _mode;
  bool _unlocked = false;
  String? _price;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _mode = widget.creds.activeMode;
    _loadUnlock();
  }

  Future<void> _loadUnlock() async {
    final unlocked = await widget.unlock.isUnlocked();
    final price = await widget.unlock.priceLabel();
    if (!mounted) return;
    setState(() {
      _unlocked = unlocked;
      _price = price;
    });
  }

  Future<void> _setMode(String mode) async {
    final t = AppLocalizations.of(context);
    if (mode == EpCredentials.modeProduction &&
        (widget.creds.productionKey == null ||
            widget.creds.productionKey!.isEmpty)) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(t.settingsNeedProdKey)));
      return;
    }
    if (mode == EpCredentials.modeProduction && !_unlocked) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(t.unlockNeed)));
      return;
    }
    final next = widget.creds.copyWith(activeMode: mode);
    await widget.store.save(next);
    setState(() => _mode = mode);
    await widget.onChanged(next);
  }

  Future<void> _buy() async {
    setState(() => _busy = true);
    final ok = await widget.unlock.buy();
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (ok) _unlocked = true;
    });
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).unlockFailed)),
      );
    }
  }

  Future<void> _restore() async {
    setState(() => _busy = true);
    final ok = await widget.unlock.restore();
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (ok) _unlocked = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return AppScaffold(
      nav: widget.nav,
      appBar: AppBar(title: Text(t.navSettings)),
      body: ListView(
        children: [
          RadioGroup<String>(
            groupValue: _mode,
            onChanged: (v) {
              if (v != null) _setMode(v);
            },
            child: Column(
              children: [
                RadioListTile<String>(
                  title: Text(t.modeTest),
                  subtitle: Text(t.modeTestHint),
                  value: EpCredentials.modeTest,
                ),
                RadioListTile<String>(
                  title: Text(t.modeProduction),
                  subtitle: Text(t.modeProductionHint),
                  value: EpCredentials.modeProduction,
                ),
              ],
            ),
          ),
          const Divider(),
          ListTile(
            leading: Icon(_unlocked ? Icons.lock_open : Icons.lock),
            title: Text(_unlocked ? t.unlockOwned : t.unlockTitle),
            subtitle: Text(_unlocked
                ? t.unlockOwnedHint
                : (_price == null
                    ? t.unlockBody
                    : '${t.unlockBody} ($_price)')),
            trailing: _unlocked
                ? null
                : FilledButton(
                    onPressed: _busy ? null : _buy,
                    child: Text(t.unlockBuy),
                  ),
          ),
          if (!_unlocked)
            ListTile(
              title: Text(t.unlockRestore),
              onTap: _busy ? null : _restore,
            ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: Text(t.settingsClearKeys),
            onTap: widget.onClearKeys,
          ),
        ],
      ),
    );
  }
}
