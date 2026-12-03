import 'package:easypost_mobile_companion/models/tracker.dart';
import 'package:easypost_mobile_companion/services/address_locator.dart';
import 'package:easypost_mobile_companion/services/carrier_pages.dart';
import 'package:easypost_mobile_companion/services/journey.dart';
import 'package:easypost_mobile_companion/services/pin_icon.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';

// EasyPost's published tracking names, read 3 December 2026.
const carriers = 'Accurate AmazonMws AmazonShipping APC AsendiaUsa AustraliaPost '
    'AxlehireV3 BetterTrucks Bluestreak CanadaPost Canpar ColumbusLastMile '
    'CourierExpress CouriersPlease CSLogistics DaiPost DeutschePostUK DeutschePost '
    'DHLEcommerceAsia DhlEcs DHLExpress DHLExpressDefault DHLPaket DoorDash Douglas '
    'DPD DPDNL DPDUK eHub EPostGlobal EPostGlobalV2 Estafeta Evri FedEx '
    'FedExCrossBorder FedExDefault FedexSmartPost FirstChoice FirstMileConcise '
    'Flexport Gio Gori GSO Hailify Henry InterlinkExpress Jet Jitsu KuronekoYamato '
    'LaserShipV2 LoomisExpress LSO Maersk OmniParcel OnTrac OntracV3 Optima '
    'OsmWorldwide OsmWorldwideV2 P2P Parcelforce Parcll PassportGlobal PostNL '
    'Purolator Quick Roadie Rover RoyalMail RoyalMailV3 SFExpress SmartKargo Sonic '
    'SpeedX SpeeDee Sway Swyft Tcc TforceConcise UDS UniUni UPSDAP UPSIparcel '
    'UPSMailInnovations UPS UsaExportPba USPS UspsShip Veho';

Tracker tracker(String carrier, {String? url, Object? evidence}) =>
    Tracker.fromJson({
      'id': 't',
      'tracking_code': 'AB 1',
      'carrier': carrier,
      'status': 'delivered',
      'public_url': url,
      'delivery_evidence': evidence,
    });

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('every EasyPost carrier has a page and a readable name', () {
    for (final c in carriers.split(' ')) {
      final page = trackingPage(tracker(c, url: 'https://track.easypost.com/x'))!;
      expect(page.url.scheme, 'https', reason: c);
      expect(carrierDisplayName(c), isNotEmpty);
    }
  });

  test('a known carrier opens its own page, the rest open EasyPost', () {
    final rm = trackingPage(tracker('RoyalMailV3', url: 'https://e.com/x'))!;
    expect(rm.name, 'Royal Mail');
    expect(rm.url.toString(), contains('royalmail.com'));
    expect(rm.url.toString(), contains('AB%201'));
    expect(trackingPage(tracker('UPSDAP'))!.url.host, 'www.ups.com');
    expect(trackingPage(tracker('Veho', url: 'https://e.com/x'))!.name, 'EasyPost');
    expect(trackingPage(tracker('Veho')), isNull);
    expect(trackingPage(tracker('Veho', url: 'http://e.com')), isNull);
  });

  test('only a safe EasyPost page is shared', () {
    expect(sharePage(tracker('UPS', url: 'https://track.easypost.com/x'))!.host,
        'track.easypost.com');
    expect(sharePage(tracker('UPS', url: 'http://e.com')), isNull);
    expect(sharePage(tracker('UPS')), isNull);
  });

  test('only https pictures of a known kind are shown', () {
    final e = tracker('UPS', evidence: [
      {'type': 'signature', 'image': 'https://e.com/s.jpg'},
      {'type': 'delivery', 'image': 'https://e.com/d.jpg'},
      {'type': 'signature', 'image': 'http://e.com/s.jpg'},
      {'type': 'other', 'image': 'https://e.com/o.jpg'},
      {'type': 'signature', 'image': null},
      'junk',
    ]).evidence;
    expect([for (final x in e) x.isSignature], [true, false]);
    expect(tracker('UPS').evidence, isEmpty);
  });

  const to = {
    'name': 'Ann Example', 'company': 'Co', 'phone': '1', 'email': 'a@b.c',
    'street1': '1 High St', 'street2': 'Flat 2', 'city': 'London',
    'zip': 'W1U 1FF', 'country': 'GB',
  };

  test('only the part that says where the address is gets sent', () {
    expect(mappableAddress(to), '1 High St, London, W1U 1FF, GB');
    expect(mappableAddress({...to, 'street1': ''}), isNull);
    expect(mappableAddress({...to, 'country': null}), isNull);
    expect(mappableAddress(null), isNull);
  });

  group('the phone geocoder', () {
    const channel = MethodChannel('easypost/geocoder');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    void answer(Object? a) =>
        messenger.setMockMethodCallHandler(channel, (_) async => a);
    tearDown(() => messenger.setMockMethodCallHandler(channel, null));

    test('is ignored when it answers from another country', () async {
      answer({'lat': 1.0, 'lon': 2.0, 'country': 'US'});
      expect(await locateAddress(to), isNull);
      answer(null);
      expect(await locateAddress(to), isNull);
    });

    test('places the delivered pin, and not the others', () async {
      answer({'lat': 51.52, 'lon': -0.15, 'country': 'GB'});
      TrackEvent at(String s) =>
          TrackEvent(status: s, message: '', city: s);
      final pins = await journeyPins([at('in_transit'), at('delivered')], to,
          (_) async => const LatLng(53, -2), locate: locateAddress);
      expect([for (final p in pins) p.point],
          [const LatLng(53, -2), const LatLng(51.52, -0.15)]);
    });

    test('is not asked about a parcel that has not been delivered', () async {
      var asked = false;
      await journeyPins(
          [TrackEvent(status: 'in_transit', message: '', city: 'X')], to,
          (_) async => null, locate: (_) async {
        asked = true;
        return null;
      });
      expect(asked, isFalse);
    });
  });

  testWidgets('a pin becomes a picture at the size of the screen', (tester) async {
    final png = await tester.runAsync(() => pinPng(statusStyle('delivered'), 3));
    expect(png!.sublist(1, 4), 'PNG'.codeUnits);
  });
}
