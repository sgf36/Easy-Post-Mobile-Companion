import 'package:latlong2/latlong.dart';

import '../models/tracker.dart';
import 'uk_postcode_areas.dart';

/// One pin: every scan of the same kind at the same place. [event] is the
/// latest of them, whose place and time the pin shows when tapped.
class JourneyPin {
  final LatLng point;
  final TrackEvent event;

  /// Position among the pins that share [point], and how many there are, so
  /// they can be drawn side by side instead of hiding one another.
  final int slot;
  final int slots;

  const JourneyPin(this.point, this.event, this.slot, this.slots);
}

/// The coordinates EasyPost gave the address when it verified it, or null.
/// Already part of the shipment, so nothing is sent anywhere to get them.
LatLng? verifiedPoint(Object? address) {
  if (address is! Map) return null;
  final v = address['verifications'];
  final delivery = v is Map ? v['delivery'] : null;
  final details = delivery is Map ? delivery['details'] : null;
  if (details is! Map) return null;
  final lat = double.tryParse('${details['latitude']}');
  final lon = double.tryParse('${details['longitude']}');
  if (lat == null || lon == null || lat.abs() > 90 || lon.abs() > 180) return null;
  if (lat == 0 && lon == 0) return null;
  return LatLng(lat, lon);
}

/// Locates each scan with [lookup] and groups the results into pins, oldest
/// kind of scan first.
Future<List<JourneyPin>> journeyPins(
  List<TrackEvent> events,
  Object? toAddress,
  Future<LatLng?> Function(TrackEvent) lookup, {
  Future<LatLng?> Function(Object? address)? locate,
}) async {
  final destination = events.any((e) => e.status == 'delivered')
      ? verifiedPoint(toAddress) ??
          checkAgainstDestination(
              await locate?.call(toAddress), 'delivered', toAddress)
      : null;
  final latest = <(LatLng, String), TrackEvent>{};
  for (final e in events) {
    final exact = e.status == 'delivered' ? destination : null;
    final point = exact ??
        (e.locationLabel == null
            ? null
            : checkAgainstDestination(
                await lookup(e), statusAtPlace(e, events), toAddress));
    if (point != null) latest[(point, e.status)] = e;
  }
  final keys = latest.keys.toList();
  return [
    for (final k in keys)
      () {
        final here = keys.where((o) => o.$1 == k.$1).toList();
        return JourneyPin(k.$1, latest[k]!, here.indexOf(k), here.length);
      }(),
  ];
}
