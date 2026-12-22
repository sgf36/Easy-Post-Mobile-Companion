import 'package:flutter/material.dart';

import '../config.dart';
import '../l10n/app_localizations.dart';
import '../models/tracker.dart';
import '../services/pairing_store.dart';
import '../services/review_prompt.dart';
import '../services/proxy_client.dart';
import '../theme.dart';
import 'claims_screen.dart';
import 'hts_screen.dart';
import 'insurance_screen.dart';
import 'manifests_screen.dart';
import 'pickups_screen.dart';
import 'refunds_screen.dart';
import 'reports_screen.dart';
import 'resource_detail_screen.dart';
import 'resource_list_screen.dart';
import 'trackers_screen.dart';

/// The app's sections, mirroring Easy-Post Desktop's sidebar.
enum Section {
  tracking,
  history,
  insurance,
  claims,
  manifests,
  pickups,
  refunds,
  reports,
  hts,
}

extension SectionMeta on Section {
  String label(AppLocalizations t) => switch (this) {
        Section.tracking => t.navTracking,
        Section.history => t.navHistory,
        Section.insurance => t.navInsurance,
        Section.claims => t.navClaims,
        Section.manifests => t.navManifests,
        Section.pickups => t.navPickups,
        Section.refunds => t.navRefunds,
        Section.reports => t.navReports,
        Section.hts => t.navHts,
      };

  IconData get icon => switch (this) {
        Section.tracking => Icons.local_shipping,
        Section.history => Icons.history,
        Section.insurance => Icons.verified_user,
        Section.claims => Icons.gavel,
        Section.manifests => Icons.list_alt,
        Section.pickups => Icons.event_available,
        Section.refunds => Icons.currency_exchange,
        Section.reports => Icons.bar_chart,
        Section.hts => Icons.travel_explore,
      };
}

/// Passed to each section so it can render the shared drawer and switch sections.
class AppNav {
  final Section current;
  final void Function(Section) onSelect;
  final Future<void> Function() onUnpair;
  const AppNav({required this.current, required this.onSelect, required this.onUnpair});
}

class HomeShell extends StatefulWidget {
  final PairingCredentials creds;
  final Future<void> Function() onUnpair;

  /// Passed through to Tracking, the only screen that can earn a rating ask.
  final ReviewPrompt review;

  /// The one client every section uses, so a 401 from any of them reaches the
  /// root and so tests can answer for the network.
  final ProxyClient proxy;

  const HomeShell({
    super.key,
    required this.creds,
    required this.onUnpair,
    required this.review,
    required this.proxy,
  });

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  Section _section = Section.tracking;

  @override
  Widget build(BuildContext context) {
    final nav = AppNav(
      current: _section,
      onSelect: (s) => setState(() => _section = s),
      onUnpair: widget.onUnpair,
    );
    final c = widget.creds;
    final proxy = widget.proxy;
    final t = AppLocalizations.of(context);
    return switch (_section) {
      Section.tracking =>
        TrackersScreen(creds: c, nav: nav, review: widget.review, proxy: proxy),
      Section.history => ResourceListScreen(
          nav: nav,
          title: t.navHistory,
          emptyText: t.historyEmpty,
          fetch: () => proxy.getShipments(c),
          searchableText: (m) => [
            (m['tracking_code'] ?? m['id'] ?? '').toString(),
            (m['to_address']?['name'] ?? '').toString(),
            formatPlace(m['to_address']),
          ].join(' '),
          row: (m) {
            final place = formatPlace(m['to_address']);
            final name = (m['to_address']?['name'] ?? '').toString().trim();
            final subtitle = name.isNotEmpty && place.isNotEmpty
                ? '$name · $place'
                : name.isNotEmpty
                    ? name
                    : place;
            return ResourceRow(
              title: (m['tracking_code'] ?? m['id'] ?? '—').toString(),
              subtitle: subtitle,
              trailing: statusText(t, m['status']),
              trailingSecondary: refundStatusText(t, m['refund_status']),
            );
          },
          detail: (m) {
            final rate = m['selected_rate'] as Map<String, dynamic>?;
            return ResourceDetailScreen(
              title: t.detailShipment,
              heading: (m['tracking_code'] ?? m['id'] ?? '—').toString(),
              fields: [
                DetailField(t.fieldStatus, statusText(t, m['status'])),
                DetailField(t.fieldCarrier,
                    carrierDisplayName((rate?['carrier'] ?? '').toString())),
                DetailField(t.fieldService, (rate?['service'] ?? '').toString()),
                DetailField(
                  t.fieldCost,
                  formatMoney(rate?['rate'],
                      currency: (rate?['currency'] ?? '').toString(),
                      locale: t.localeName),
                ),
                DetailField(t.insuranceFromAddress, formatAddress(m['from_address'])),
                DetailField(t.insuranceToAddress, formatAddress(m['to_address'])),
                DetailField(t.fieldCreated, _when(t, m['created_at'])),
                // Only when a refund was asked for. EasyPost keeps no dates of
                // its own for one — `POST /shipments/{id}/refund` sets the
                // status and creates no record — so the nearest thing is the
                // shipment's own updated_at, shown under its true name because
                // it moves on any change, not only on a refund.
                if (refundStatusText(t, m['refund_status']).isNotEmpty) ...[
                  DetailField(
                      t.fieldRefundStatus, refundStatusText(t, m['refund_status'])),
                  DetailField(t.fieldLastUpdated, _when(t, m['updated_at'])),
                ],
              ],
            );
          },
        ),
      Section.insurance => InsuranceScreen(nav: nav, creds: c, proxy: proxy),
      Section.claims => ClaimsScreen(nav: nav, creds: c, proxy: proxy),
      Section.manifests => ManifestsScreen(nav: nav, creds: c, proxy: proxy),
      Section.pickups => PickupsScreen(nav: nav, creds: c, proxy: proxy),
      Section.refunds => RefundsScreen(nav: nav, creds: c, proxy: proxy),
      Section.reports => ReportsScreen(nav: nav, creds: c, proxy: proxy),
      Section.hts => HtsScreen(nav: nav),
    };
  }

  /// An EasyPost timestamp in the reader's own date format, or nothing at all
  /// when it is absent or unparseable — never the raw ISO string.
  static String _when(AppLocalizations t, dynamic raw) =>
      formatDateTime(DateTime.tryParse((raw ?? '').toString()), t.localeName);
}

/// Shared chrome for every section: a modal drawer on the phone flavour, a
/// permanent sidebar on the tablet flavour (the desktop app's layout, on a
/// tablet).
class AppScaffold extends StatelessWidget {
  final AppNav nav;
  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget? floatingActionButton;

  /// Tests pass this so they can exercise the sidebar without a flavour.
  final bool? forceSidebar;

  const AppScaffold({
    super.key,
    required this.nav,
    this.appBar,
    required this.body,
    this.floatingActionButton,
    this.forceSidebar,
  });

  bool get _sidebar => forceSidebar ?? Config.isTabletBuild;

  @override
  Widget build(BuildContext context) {
    final content = Scaffold(
      appBar: appBar,
      drawer: _sidebar ? null : NavDrawer(nav: nav),
      body: body,
      floatingActionButton: floatingActionButton,
    );
    if (!_sidebar) return content;
    return Row(
      children: [
        SizedBox(
          width: 280,
          child: Material(
            color: Brand.surface,
            child: NavDrawer(nav: nav, permanent: true),
          ),
        ),
        const VerticalDivider(width: 1, thickness: 1, color: Brand.border),
        Expanded(child: content),
      ],
    );
  }
}

/// The shared navigation drawer, or a permanent sidebar when [permanent].
class NavDrawer extends StatelessWidget {
  final AppNav nav;

  /// When true this is a sidebar, not a modal drawer: it does not wrap in
  /// [Drawer] and it does not pop the navigator on a tap.
  final bool permanent;

  const NavDrawer({super.key, required this.nav, this.permanent = false});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final panel = SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Image.asset('assets/icon/app_icon.png', height: 36, width: 36),
                const SizedBox(width: 12),
                // The product name, shortened to fit the drawer header. A
                // brand, so it is not translated — same rule as the carrier
                // names.
                Expanded(
                  child: Text(Config.productNameShort,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView(
              children: [
                _header(t.navSectionManage),
                for (final s in [
                  Section.tracking,
                  Section.history,
                  Section.insurance,
                  Section.claims,
                  Section.manifests,
                  Section.pickups,
                  Section.refunds,
                ])
                  _tile(context, s),
                _header(t.navSectionTools),
                for (final s in [Section.reports, Section.hts]) _tile(context, s),
              ],
            ),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.link_off),
            title: Text(t.drawerUnpair),
            onTap: () {
              if (!permanent) Navigator.of(context).pop();
              nav.onUnpair();
            },
          ),
        ],
      ),
    );
    return permanent ? panel : Drawer(child: panel);
  }

  Widget _header(String text) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
        child: Text(text.toUpperCase(),
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Brand.muted, letterSpacing: 0.5)),
      );

  Widget _tile(BuildContext context, Section s) {
    final selected = s == nav.current;
    return ListTile(
      leading: Icon(s.icon, color: selected ? Brand.accent : null),
      title: Text(s.label(AppLocalizations.of(context)),
          style: TextStyle(color: selected ? Brand.accent : null, fontWeight: selected ? FontWeight.w600 : null)),
      selected: selected,
      selectedTileColor: Brand.accentSoft,
      onTap: () {
        if (!permanent) Navigator.of(context).pop();
        if (!selected) nav.onSelect(s);
      },
    );
  }
}
