import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/tracker.dart';
import '../services/dashboard.dart';
import '../services/error_text.dart';
import '../services/pairing_store.dart';
import '../services/proxy_client.dart';
import '../theme.dart';
import 'home_shell.dart';

class DashboardScreen extends StatefulWidget {
  final AppNav nav;
  final PairingCredentials creds;
  final ProxyClient proxy;
  final String mode;

  const DashboardScreen({
    super.key,
    required this.nav,
    required this.creds,
    required this.proxy,
    required this.mode,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late Future<DashboardSummary> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<DashboardSummary> _load() async {
    final shipments = await widget.proxy.getShipments(widget.creds);
    final trackers = await widget.proxy.getTrackers(widget.creds);
    return buildDashboardSummary(
      shipments: shipments,
      trackers: trackers,
      mode: widget.mode,
    );
  }

  Future<void> _refresh() async {
    final f = _load();
    setState(() => _future = f);
    await f.catchError((_) => buildDashboardSummary(
          shipments: const [],
          trackers: const [],
          mode: widget.mode,
        ));
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return AppScaffold(
      nav: widget.nav,
      appBar: AppBar(title: Text(t.navDashboard)),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: FutureBuilder<DashboardSummary>(
          future: _future,
          builder: (context, snap) {
            if (snap.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snap.hasError) {
              return ListView(children: [
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(describeError(t, snap.error),
                      textAlign: TextAlign.center),
                ),
              ]);
            }
            final s = snap.data!;
            if (s.isEmpty) {
              return ListView(children: [
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Text(t.dashboardEmpty, textAlign: TextAlign.center),
                      const SizedBox(height: 16),
                      FilledButton(
                        onPressed: () =>
                            widget.nav.onSelect(Section.createShipment),
                        child: Text(t.navCreateShipment),
                      ),
                    ],
                  ),
                ),
              ]);
            }
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _tile(t.dashboardShipments, '${s.shipmentCount}'),
                    _tile(t.dashboardOpenTrackers, '${s.openTrackers}'),
                    _tile(t.dashboardSpend, s.spend.spendLabel(t.localeName)),
                    if (s.spend.pendingRefundsByCurrency.isNotEmpty)
                      _tile(t.dashboardPendingRefunds,
                          s.spend.pendingRefundsLabel(t.localeName)),
                  ],
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerLeft,
                  child: FilledButton(
                    onPressed: () =>
                        widget.nav.onSelect(Section.createShipment),
                    child: Text(t.navCreateShipment),
                  ),
                ),
                if (s.problems.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  Text(t.dashboardProblems,
                      style: const TextStyle(
                          fontWeight: FontWeight.w700, color: Brand.accent)),
                  for (final p in s.problems)
                    ListTile(
                      title: Text(
                          (p['tracking_code'] ?? p['id'] ?? '—').toString()),
                      subtitle: Text(statusText(t, p['status'])),
                      onTap: () => widget.nav.onSelect(Section.tracking),
                    ),
                ],
                if (s.recentShipments.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Text(t.dashboardRecent,
                      style: const TextStyle(
                          fontWeight: FontWeight.w700, color: Brand.accent)),
                  for (final m in s.recentShipments)
                    ListTile(
                      title: Text(
                          (m['tracking_code'] ?? m['id'] ?? '—').toString()),
                      subtitle: Text(formatPlace(m['to_address'])),
                      trailing: Text(statusText(t, m['status'])),
                      onTap: () => widget.nav.onSelect(Section.history),
                    ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _tile(String label, String value) {
    return SizedBox(
      width: 220,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: Brand.muted)),
              const SizedBox(height: 8),
              Text(value,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.w700)),
            ],
          ),
        ),
      ),
    );
  }
}
