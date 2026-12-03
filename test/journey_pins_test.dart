import 'package:easypost_mobile_companion/models/tracker.dart';
import 'package:easypost_mobile_companion/services/journey.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';

void main() {
  const ny = LatLng(40.7, -74.0);
  const fl = LatLng(28.2, -81.6);
  TrackEvent at(String status, String? city) =>
      TrackEvent(status: status, message: '', city: city);
  Future<LatLng?> lookup(TrackEvent e) async =>
      {'New York': ny, 'Davenport': fl}[e.city];

  test('each kind of scan at a place gets its own pin, beside the others', () async {
    final pins = await journeyPins([
      at('in_transit', 'New York'),
      at('in_transit', 'New York'),
      at('out_for_delivery', 'Davenport'),
      at('delivered', 'Davenport'),
    ], null, lookup);
    expect([for (final p in pins) (p.point, p.event.status, p.slot, p.slots)], [
      (ny, 'in_transit', 0, 1),
      (fl, 'out_for_delivery', 0, 2),
      (fl, 'delivered', 1, 2),
    ]);
  });

  Map<String, dynamic> verified(Object? lat, Object? lon) => {
        'verifications': {
          'delivery': {
            'details': {'latitude': lat, 'longitude': lon}
          }
        }
      };

  test('only a delivered scan uses the coordinates of the address', () async {
    final to = verified(28.25, '-81.65');
    final pins = await journeyPins(
        [at('out_for_delivery', 'Davenport'), at('delivered', null)], to, lookup);
    expect([for (final p in pins) p.point], [fl, const LatLng(28.25, -81.65)]);
  });

  test('an address without usable coordinates gives none', () {
    for (final a in [null, {}, verified(null, null), verified(0, 0), verified(99, 1)]) {
      expect(verifiedPoint(a), isNull);
    }
  });
}
