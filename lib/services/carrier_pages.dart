import '../models/tracker.dart';

/// Each carrier's own tracking page, keyed by [_key] of EasyPost's carrier
/// name. Only carriers whose page takes the number in its address are here;
/// the rest open EasyPost's page for the parcel, which covers every carrier.
const _pages = <String, String>{
  'amazonshipping': 'https://track.amazon.com/tracking/{n}',
  'australiapost': 'https://auspost.com.au/mypost/track/details/{n}',
  'canadapost':
      'https://www.canadapost-postescanada.ca/track-reperage/en#/search?searchFor={n}',
  'dhlexpress':
      'https://www.dhl.com/global-en/home/tracking/tracking-express.html?submit=1&tracking-id={n}',
  'dhlpaket':
      'https://www.dhl.de/en/privatkunden/pakete-empfangen/verfolgen.html?piececode={n}',
  'evri': 'https://www.evri.com/track/parcel/{n}',
  'fedex': 'https://www.fedex.com/fedextrack/?trknbr={n}',
  'ontrac': 'https://www.ontrac.com/tracking/?number={n}',
  'parcelforce':
      'https://www.parcelforce.com/track-trace?trackNumber={n}',
  'purolator': 'https://www.purolator.com/en/shipping/tracker?pin={n}',
  'royalmail': 'https://www.royalmail.com/track-your-item#/tracking-results/{n}',
  'ups': 'https://www.ups.com/track?tracknum={n}',
  'usps': 'https://tools.usps.com/go/TrackConfirmAction?tLabels={n}',
};

/// The other names EasyPost uses for a carrier that has a page above.
const _aliases = <String, String>{
  'dhlexpressdefault': 'dhlexpress',
  'fedexdefault': 'fedex',
  'fedexsmartpost': 'fedex',
  'fedexgroundeconomy': 'fedex',
  'fedexcrossborder': 'fedex',
  'hermes': 'evri',
  'hermesuk': 'evri',
  'ontracv3': 'ontrac',
  'lasershipv2': 'ontrac',
  'lasership': 'ontrac',
  'royalmailv3': 'royalmail',
  'upsdap': 'ups',
  'upsmailinnovations': 'ups',
  'uspsship': 'usps',
};

String _key(String carrier) {
  final k = carrier
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9]'), '')
      .replaceFirst(RegExp(r'(byoca|wallet)$'), '');
  return _aliases[k] ?? k;
}

/// Where to send someone for the carrier's own view of [t], which may show a
/// signature this app cannot get. Null when there is nowhere to send them.
({String name, Uri url})? trackingPage(Tracker t) {
  final page = _pages[_key(t.carrier)];
  if (page != null && t.trackingCode.isNotEmpty) {
    return (
      name: carrierDisplayName(t.carrier).replaceFirst(RegExp(r' V\d+$'), ''),
      url: Uri.parse(
          page.replaceFirst('{n}', Uri.encodeComponent(t.trackingCode))),
    );
  }
  final own = sharePage(t);
  return own == null ? null : (name: 'EasyPost', url: own);
}

/// EasyPost's live page for [t], which anyone can open in a browser. It shows
/// the parcel's progress and no names or addresses, so it is safe to pass on.
Uri? sharePage(Tracker t) {
  final own = Uri.tryParse(t.publicUrl ?? '');
  return own != null && own.scheme == 'https' ? own : null;
}
