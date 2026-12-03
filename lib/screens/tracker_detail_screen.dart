import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/app_localizations.dart';
import '../models/tracker.dart';
import '../services/geocode.dart';
import '../services/address_locator.dart';
import '../services/carrier_pages.dart';
import '../services/journey.dart';
import '../services/pin_icon.dart';
import 'native_journey_map.dart';
import 'resource_detail_screen.dart';

class TrackerDetailScreen extends StatelessWidget {
  final Tracker tracker;

  /// The shipment this parcel's label was bought on, or null when the tracker
  /// has none — in which case nothing is shown rather than a guess.
  final Map<String, dynamic>? shipment;

  const TrackerDetailScreen({super.key, required this.tracker, this.shipment});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final ss = statusStyle(tracker.status);
    final cc = carrierColor(tracker.carrier);
    final events = tracker.events.reversed.toList(); // newest first

    return Scaffold(
      appBar: AppBar(
        title: Text(tracker.trackingCode),
        actions: [
          if (sharePage(tracker) case final page?) _ShareButton(page),
        ],
      ),
      body: ListView(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(backgroundColor: cc, child: Icon(ss.icon, color: Colors.white)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(tracker.carrier.isEmpty ? t.carrierUnknown : carrierDisplayName(tracker.carrier),
                              style: TextStyle(color: cc, fontWeight: FontWeight.bold, fontSize: 16)),
                          Text(statusLabel(t, tracker.status),
                              style: TextStyle(color: ss.color, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // The same labels and layout as a shipment's page in History,
                // so one parcel reads the same whichever list it was opened
                // from. All four come from the shipment the label was bought
                // on; a tracker added by number has none and shows none.
                for (final field in _shipmentFields(t))
                  DetailFieldRow(field: field),
                if (statusDetailText(tracker.status, tracker.statusDetail) != null)
                  _infoRow(Icons.info_outline,
                      statusDetailText(tracker.status, tracker.statusDetail)!),
                if (tracker.estDelivery != null)
                  _infoRow(
                      Icons.event,
                      t.detailEstimatedDelivery(
                          formatDate(tracker.estDelivery, t.localeName))),
                if (tracker.signedBy != null && tracker.signedBy!.isNotEmpty)
                  _infoRow(Icons.draw, t.detailSignedBy(tracker.signedBy!)),
                for (final e in tracker.evidence) _Evidence(e),
                if (trackingPage(tracker) case final page?)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.open_in_new, size: 18),
                      label: Text(t.detailViewOn(page.name)),
                      onPressed: () => launchUrl(page.url,
                          mode: LaunchMode.externalApplication),
                    ),
                  ),
              ],
            ),
          ),

          // Journey map (best-effort; city-level pins)
          if (events.any((e) =>
              e.locationLabel != null ||
              (e.status == 'delivered' &&
                  mappableAddress(shipment?['to_address']) != null)))
            _JourneyMap(tracker: tracker, toAddress: shipment?['to_address']),

          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(t.detailHistoryHeading, style: Theme.of(context).textTheme.titleMedium),
          ),
          if (events.isEmpty)
            Padding(
              padding: const EdgeInsets.all(24),
              child: Text(t.detailNoScanHistory, textAlign: TextAlign.center),
            ),
          for (var i = 0; i < events.length; i++)
            _TimelineRow(event: events[i], isFirst: i == 0, isLast: i == events.length - 1),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  /// What the shipment says about this parcel, in the order it is asked about:
  /// where it is going, when the label was bought, and how a refund on it has
  /// got on.
  ///
  /// The refund's own dates are not here because EasyPost does not keep them:
  /// asking for a refund sets `refund_status` on the shipment and creates no
  /// record of its own. `updated_at` is the nearest thing, and it is shown
  /// under its true name — it moves on any change, not only on a refund.
  List<DetailField> _shipmentFields(AppLocalizations t) {
    final s = shipment;
    if (s == null) return const [];
    final refund = refundStatusText(t, s['refund_status']);
    final created = formatDateTime(
        DateTime.tryParse((s['created_at'] ?? '').toString()), t.localeName);
    final updated = formatDateTime(
        DateTime.tryParse((s['updated_at'] ?? '').toString()), t.localeName);
    return [
      if (formatAddress(s['to_address']).isNotEmpty)
        DetailField(t.insuranceToAddress, formatAddress(s['to_address'])),
      if (created.isNotEmpty) DetailField(t.fieldCreated, created),
      if (refund.isNotEmpty) DetailField(t.fieldRefundStatus, refund),
      if (refund.isNotEmpty && updated.isNotEmpty)
        DetailField(t.fieldLastUpdated, updated),
    ];
  }

  Widget _infoRow(IconData icon, String text) => Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Row(
          children: [
            Icon(icon, size: 16, color: Colors.grey),
            const SizedBox(width: 8),
            Expanded(child: Text(text)),
          ],
        ),
      );
}

/// The phone's own share sheet, for a link anyone can open in a browser.
class _ShareButton extends StatelessWidget {
  final Uri page;
  const _ShareButton(this.page);

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.adaptive.share),
      tooltip: MaterialLocalizations.of(context).shareButtonLabel,
      onPressed: () {
        // iPad opens the sheet from this button and needs to know where it is.
        final box = context.findRenderObject()! as RenderBox;
        SharePlus.instance.share(ShareParams(
          uri: page,
          sharePositionOrigin: box.localToGlobal(Offset.zero) & box.size,
        ));
      },
    );
  }
}

/// A proof-of-delivery picture. EasyPost does not promise to keep them, so one
/// that has gone says so rather than leaving a gap.
class _Evidence extends StatelessWidget {
  final DeliveryEvidence evidence;
  const _Evidence(this.evidence);

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final label =
        evidence.isSignature ? t.detailSignature : t.detailDeliveryPhoto;
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            // White because a signature may be black on transparent.
            child: Container(
              color: Colors.white,
              constraints: const BoxConstraints(maxHeight: 240),
              child: Image.network(
                evidence.image.toString(),
                fit: BoxFit.contain,
                semanticLabel: label,
                errorBuilder: (_, _, _) => Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(t.detailEvidenceGone,
                      style: const TextStyle(color: Colors.black54)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TimelineRow extends StatelessWidget {
  final TrackEvent event;
  final bool isFirst;
  final bool isLast;
  const _TimelineRow({required this.event, required this.isFirst, required this.isLast});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final ss = statusStyle(event.status);
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Timeline gutter: connector line + status dot.
          SizedBox(
            width: 56,
            child: Column(
              children: [
                Container(width: 2, height: 10, color: isFirst ? Colors.transparent : Colors.grey.shade300),
                Icon(ss.icon, color: ss.color, size: 22),
                Expanded(child: Container(width: 2, color: isLast ? Colors.transparent : Colors.grey.shade300)),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 16, top: 6, bottom: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(event.message.isEmpty ? statusLabel(t, event.status) : event.message,
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 2),
                  Text(
                    [event.locationLabel, formatDateTime(event.datetime, t.localeName)]
                        .where((s) => s != null && s.isNotEmpty)
                        .join('  ·  '),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Journey map. Geocodes each scan location via OSM (cached) and drops a pin per
/// kind of scan at each place, in that status's own icon and colour. Degrades
/// to a note if nothing can be located.
class _JourneyMap extends StatefulWidget {
  final Tracker tracker;
  final Object? toAddress;
  const _JourneyMap({required this.tracker, this.toAddress});

  @override
  State<_JourneyMap> createState() => _JourneyMapState();
}

class _JourneyMapState extends State<_JourneyMap> {
  bool _loading = true;
  List<JourneyPin> _pins = const [];

  @override
  void initState() {
    super.initState();
    _geocode();
  }

  Future<void> _geocode() async {
    final pins = await journeyPins(
      widget.tracker.events,
      widget.toAddress,
      // The event's own country when it has one, otherwise the journey's.
      // Royal Mail scans carry a city and nothing else, and an uncountried
      // city is what the geocoder now refuses outright.
      (e) => Geocoder.lookup(
        city: e.city,
        state: e.state,
        country: e.country?.trim().isNotEmpty == true
            ? e.country
            : widget.tracker.fallbackCountry,
      ),
      locate: locateAddress,
    );
    if (!mounted) return;
    setState(() {
      _pins = pins;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const SizedBox(height: 220, child: Center(child: CircularProgressIndicator()));
    }
    if (_pins.isEmpty) {
      return SizedBox(
        height: 60,
        child: Center(
          child: Text(AppLocalizations.of(context).detailMapUnavailable,
              style: const TextStyle(color: Colors.grey)),
        ),
      );
    }
    final t = AppLocalizations.of(context);
    final points = <LatLng>[];
    for (final p in _pins) {
      if (!points.contains(p.point)) points.add(p.point);
    }
    final map = SizedBox(
      height: 320,
      child: hasNativeMap ? NativeJourneyMap(pins: _pins) : FlutterMap(
        options: MapOptions(
          initialCameraFit: CameraFit.coordinates(
            coordinates: points,
            padding: const EdgeInsets.all(56),
            maxZoom: 12,
          ),
          interactionOptions: const InteractionOptions(flags: InteractiveFlag.all & ~InteractiveFlag.rotate),
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.spencerfields.easypostmobilecompanion',
          ),
          if (points.length > 1)
            PolylineLayer(
              polylines: [
                Polyline(
                  points: points,
                  color: Theme.of(context).colorScheme.primary,
                  strokeWidth: 3,
                  pattern: StrokePattern.dashed(segments: const [12, 8]),
                ),
              ],
            ),
          // Required, not decorative. OpenStreetMap's data is licensed under
          // the ODbL, which obliges anything displaying it to credit the
          // contributors; the tiles were being drawn with no credit at all.
          // Left untranslated on purpose — it is the attribution string the
          // licence names, and it travels as-is for the same reason a carrier
          // brand does.
          const Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: EdgeInsets.fromLTRB(4, 4, 16, 4),
              child: ColoredBox(
                color: Color(0xCCFFFFFF),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  child: Text(
                    '© OpenStreetMap contributors',
                    style: TextStyle(fontSize: 9, color: Color(0xFF424242)),
                  ),
                ),
              ),
            ),
          ),
          MarkerLayer(
            markers: [
              for (final p in _pins)
                Marker(
                  point: p.point,
                  width: pinPitch * p.slots,
                  height: 36,
                  child: Align(
                    alignment: p.slots == 1
                        ? Alignment.center
                        : Alignment(2.0 * p.slot / (p.slots - 1) - 1, 0),
                    child: _PinIcon(event: p.event),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
    final statuses = {for (final p in _pins) p.event.status};
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(borderRadius: BorderRadius.circular(20), child: map),
          const SizedBox(height: 8),
          Wrap(
            spacing: 16,
            runSpacing: 4,
            children: [
              for (final s in statuses)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(statusStyle(s).icon, size: 16, color: statusStyle(s).color),
                    const SizedBox(width: 4),
                    Text(statusLabel(t, s),
                        style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PinIcon extends StatelessWidget {
  final TrackEvent event;
  const _PinIcon({required this.event});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final style = statusStyle(event.status);
    return Tooltip(
      triggerMode: TooltipTriggerMode.tap,
      showDuration: const Duration(seconds: 4),
      message: [
        statusLabel(t, event.status),
        event.locationLabel,
        formatDateTime(event.datetime, t.localeName),
      ].where((s) => s != null && s.isNotEmpty).join('\n'),
      child: Container(
        width: pinSize,
        height: pinSize,
        decoration: BoxDecoration(
          color: style.color,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 2),
          boxShadow: const [BoxShadow(blurRadius: 4, color: Color(0x66000000))],
        ),
        child: Icon(style.icon, size: 18, color: Colors.white),
      ),
    );
  }
}
