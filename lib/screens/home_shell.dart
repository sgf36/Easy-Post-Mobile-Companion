import 'package:flutter/material.dart';

import '../config.dart';
import '../l10n/app_localizations.dart';
import '../models/tracker.dart';
import '../services/pairing_store.dart';
import '../services/review_prompt.dart';
import '../services/proxy_client.dart';
import '../theme.dart';
import 'address_book_screen.dart';
import 'batch_screen.dart';
import 'claims_screen.dart';
import 'create_shipment_screen.dart';
import 'dashboard_screen.dart';
import 'hts_screen.dart';
import 'insurance_screen.dart';
import 'manifests_screen.dart';
import 'pickups_screen.dart';
import 'refunds_screen.dart';
import 'reports_screen.dart';
import 'resource_detail_screen.dart';
import 'resource_list_screen.dart';
import 'settings_screen.dart';
import 'trackers_screen.dart';
import '../services/addresses.dart';
import '../services/easypost_api.dart';
import '../services/ep_credentials.dart';
import '../services/production_unlock.dart';

/// The app's sections, mirroring Easy-Post Desktop's sidebar.
enum Section {
  dashboard,
  createShipment,
  batch,
  addressBook,
  tracking,
  history,
  insurance,
  claims,
  manifests,
  pickups,
  refunds,
  reports,
  hts,
  settings,
}

extension SectionMeta on Section {
  String label(AppLocalizations t) => switch (this) {
        Section.dashboard => t.navDashboard,
        Section.createShipment => t.navCreateShipment,
        Section.batch => t.navBatch,
        Section.addressBook => t.navAddressBook,
        Section.tracking => t.navTracking,
        Section.history => t.navHistory,
        Section.insurance => t.navInsurance,
        Section.claims => t.navClaims,
        Section.manifests => t.navManifests,
        Section.pickups => t.navPickups,
        Section.refunds => t.navRefunds,
        Section.reports => t.navReports,
        Section.hts => t.navHts,
        Section.settings => t.navSettings,
      };

  IconData get icon => switch (this) {
        Section.dashboard => Icons.dashboard,
        Section.createShipment => Icons.add_box,
        Section.batch => Icons.library_add,
        Section.addressBook => Icons.contacts,
        Section.tracking => Icons.local_shipping,
        Section.history => Icons.history,
        Section.insurance => Icons.verified_user,
        Section.claims => Icons.gavel,
        Section.manifests => Icons.list_alt,
        Section.pickups => Icons.event_available,
        Section.refunds => Icons.currency_exchange,
        Section.reports => Icons.bar_chart,
        Section.hts => Icons.travel_explore,
        Section.settings => Icons.settings,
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

  /// Tablet console only: EasyPost key on the device, not a pairing.
  final EasyPostApi? api;
  final EpCredentials? epCreds;
  final EpCredentialStore? epStore;
  final Future<void> Function(EpCredentials)? onEpChanged;
  final AddressBookStore? addressBook;
  final ProductionUnlock? unlock;

  const HomeShell({
    super.key,
    this.api,
    this.epCreds,
    this.epStore,
    this.onEpChanged,
    this.addressBook,
    this.unlock,
    required this.creds,
    required this.onUnpair,
    required this.review,
    required this.proxy,
  });

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  late Section _section = widget.api != null
      ? Section.dashboard
      : Section.tracking;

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
      Section.dashboard => DashboardScreen(
          nav: nav,
          creds: c,
          proxy: proxy,
          mode: widget.epCreds?.activeMode ?? 'test',
        ),
      Section.createShipment => CreateShipmentScreen(
          nav: nav,
          api: widget.api!,
          creds: widget.epCreds!,
          book: widget.addressBook,
        ),
      Section.batch => BatchScreen(
          nav: nav,
          api: widget.api!,
          book: widget.addressBook!,
          mode: widget.epCreds!.activeMode,
        ),
      Section.addressBook => AddressBookScreen(
          nav: nav,
          api: widget.api!,
          store: widget.addressBook!,
          mode: widget.epCreds!.activeMode,
        ),
      Section.settings => SettingsScreen(
          nav: nav,
          creds: widget.epCreds!,
          store: widget.epStore!,
          onChanged: widget.onEpChanged!,
          onClearKeys: widget.onUnpair,
          unlock: widget.unlock ?? const OpenProductionUnlock(),
        ),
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
                if (Config.isTabletBuild) ...[
                  _header(t.navSectionShipping),
                  for (final s in [
                    Section.dashboard,
                    Section.createShipment,
                    Section.batch,
                    Section.addressBook,
                    Section.manifests,
                  ])
                    _tile(context, s),
                ],
                _header(t.navSectionManage),
                for (final s in [
                  Section.tracking,
                  Section.history,
                  Section.insurance,
                  Section.claims,
                  if (!Config.isTabletBuild) Section.manifests,
                  Section.pickups,
                  Section.refunds,
                ])
                  _tile(context, s),
                _header(t.navSectionTools),
                for (final s in [
                  Section.reports,
                  Section.hts,
                  if (Config.isTabletBuild) Section.settings,
                ])
                  _tile(context, s),
              ],
            ),
          ),
          if (!Config.isTabletBuild) ...[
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
