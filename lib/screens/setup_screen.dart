import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../config.dart';
import '../l10n/app_localizations.dart';
import '../services/demo_api.dart';
import '../services/ep_credentials.dart';
import '../theme.dart';

/// First-run key entry for the tablet console. Desktop: `setup_wizard.py`.
class SetupScreen extends StatefulWidget {
  final EpCredentialStore store;
  final void Function(EpCredentials) onReady;

  const SetupScreen({super.key, required this.store, required this.onReady});

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  final _test = TextEditingController();
  final _prod = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _test.dispose();
    _prod.dispose();
    super.dispose();
  }

  Future<void> _continue() async {
    final test = _test.text.trim();
    final prod = _prod.text.trim();
    if (test.isEmpty && prod.isEmpty) {
      setState(() => _error = AppLocalizations.of(context).setupNeedOneKey);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    final creds = EpCredentials(
      testKey: test.isEmpty ? null : test,
      productionKey: prod.isEmpty ? null : prod,
      activeMode: test.isNotEmpty
          ? EpCredentials.modeTest
          : EpCredentials.modeProduction,
    );
    await widget.store.save(creds);
    if (!mounted) return;
    widget.onReady(creds);
  }

  Future<void> _reviewCode() async {
    final t = AppLocalizations.of(context);
    final controller = TextEditingController();
    final code = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(t.pairReviewDialogTitle),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(hintText: t.pairReviewCodeHint),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(t.actionCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: Text(t.setupContinue),
          ),
        ],
      ),
    );
    controller.dispose();
    if (code == null) return;
    if (code != Config.reviewCode) {
      if (!mounted) return;
      setState(() => _error = t.errorReviewCodeRejected);
      return;
    }
    final creds = const EpCredentials(
      testKey: DemoEasyPostApi.key,
      activeMode: EpCredentials.modeTest,
    );
    await widget.store.save(creds);
    if (!mounted) return;
    widget.onReady(creds);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: Brand.background,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: Card(
            margin: const EdgeInsets.all(24),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(32, 28, 32, 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(t.setupTitle,
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  Text(t.setupSubtitle,
                      style: const TextStyle(color: Brand.muted)),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _test,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: t.setupTestKey,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _prod,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: t.setupProductionKey,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton(
                      onPressed: () => launchUrl(
                        Uri.parse('https://www.easypost.com/account/api-keys'),
                      ),
                      child: Text(t.setupFindKeys),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton(
                      onPressed: _busy ? null : _reviewCode,
                      child: Text(t.pairEnterReviewCode),
                    ),
                  ),
                  if (_error != null) ...[
                    Text(_error!, style: const TextStyle(color: Colors.red)),
                    const SizedBox(height: 8),
                  ],
                  FilledButton(
                    onPressed: _busy ? null : _continue,
                    child: _busy
                        ? const SizedBox(
                            height: 18,
                            width: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(t.setupContinue),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
