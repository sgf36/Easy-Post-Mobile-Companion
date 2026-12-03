import 'package:easypost_mobile_companion/models/tracker.dart';
import 'package:easypost_mobile_companion/services/uk_postcode_areas.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';

void main() {
  const swansea = LatLng(51.6180, -3.9467);
  const clerkenwell = LatLng(51.5247, -0.1120);
  const w1 = {'zip': 'W1U 1FF', 'country': 'GB'};
  const ec4 = {'zip': 'ec4v 6rn', 'country': 'GB'};
  double km(LatLng a, LatLng b) => const Distance().as(LengthUnit.Kilometer, a, b);

  test('a delivery to London is not pinned in Swansea', () {
    final p = checkAgainstDestination(swansea, 'delivered', w1)!;
    expect(km(p, clerkenwell), lessThan(15));
  });

  test('a delivery the map service cannot find still gets a pin', () {
    final p = checkAgainstDestination(null, 'delivered', ec4)!;
    expect(km(p, clerkenwell), lessThan(5));
  });

  test('a plausible answer is kept', () {
    expect(checkAgainstDestination(clerkenwell, 'delivered', w1), clerkenwell);
  });

  test('scans away from the destination are left alone', () {
    for (final s in ['in_transit', 'return_to_sender', 'failure']) {
      expect(checkAgainstDestination(swansea, s, w1), swansea);
      expect(checkAgainstDestination(null, s, w1), isNull);
    }
  });

  test('an earlier scan at the delivery office is judged as the delivery is', () {
    TrackEvent at(String status, String city) =>
        TrackEvent(status: status, message: '', city: city);
    final journey = [
      at('in_transit', 'Leeds MC'),
      at('in_transit', 'Manchester South East DO'),
      at('delivered', 'Manchester South East DO'),
    ];
    expect(journey.map((e) => statusAtPlace(e, journey)),
        ['in_transit', 'delivered', 'delivered']);
  });

  test('no shipment, foreign or unreadable destination changes nothing', () {
    for (final to in [
      null,
      {'zip': '10001', 'country': 'US'},
      {'zip': '', 'country': 'GB'},
      {'zip': 'QQ1 1AA', 'country': 'GB'},
    ]) {
      expect(checkAgainstDestination(swansea, 'delivered', to), swansea);
    }
  });

  test('a depot code at the end of the city is spelled out', () {
    String? label(String city) =>
        TrackEvent(status: 'delivered', message: '', city: city).locationLabel;
    expect(label('Mount Pleasant W DO'), 'Mount Pleasant W Delivery Office');
    expect(label('Langley MC'), 'Langley Mail Centre');
    expect(label('Washington DC'), 'Washington DC');
  });
}
