import 'package:latlong2/latlong.dart';

import '../models/tracker.dart';

/// Centre and radius in km of each Great Britain and Northern Ireland postcode
/// area, averaged from postcodes.io district centres.
///
/// Held in the app so a pin can be checked against where a parcel is going
/// without sending any part of the recipient's address to the map service: the
/// privacy policy says only scan locations are sent.
const Map<String, (LatLng, int)> _areas = {
  'AB': (LatLng(57.15, -2.39), 57),
  'AL': (LatLng(51.78, -0.27), 8),
  'B': (LatLng(52.46, -1.89), 32),
  'BA': (LatLng(51.17, -2.46), 29),
  'BB': (LatLng(53.79, -2.33), 17),
  'BD': (LatLng(53.8, -1.78), 15),
  'BH': (LatLng(50.73, -1.89), 19),
  'BL': (LatLng(53.58, -2.42), 9),
  'BN': (LatLng(50.84, -0.13), 32),
  'BR': (LatLng(51.39, 0.05), 8),
  'BS': (LatLng(51.46, -2.61), 21),
  'BT': (LatLng(54.56, -6.04), 55),
  'CA': (LatLng(54.74, -3.04), 49),
  'CB': (LatLng(52.22, 0.23), 21),
  'CF': (LatLng(51.54, -3.28), 17),
  'CH': (LatLng(53.26, -3.02), 19),
  'CM': (LatLng(51.75, 0.41), 21),
  'CO': (LatLng(51.91, 0.89), 25),
  'CR': (LatLng(51.35, -0.1), 8),
  'CT': (LatLng(51.27, 1.21), 22),
  'CV': (LatLng(52.42, -1.53), 23),
  'CW': (LatLng(53.15, -2.46), 18),
  'DA': (LatLng(51.44, 0.21), 12),
  'DD': (LatLng(56.55, -2.85), 34),
  'DE': (LatLng(52.97, -1.54), 29),
  'DG': (LatLng(55.05, -3.92), 73),
  'DH': (LatLng(54.83, -1.6), 16),
  'DL': (LatLng(54.49, -1.64), 25),
  'DN': (LatLng(53.56, -0.85), 54),
  'DT': (LatLng(50.74, -2.56), 27),
  'DY': (LatLng(52.47, -2.16), 15),
  'E': (LatLng(51.55, -0.02), 8),
  'EC': (LatLng(51.52, -0.09), 1),
  'EH': (LatLng(55.92, -3.16), 32),
  'EN': (LatLng(51.68, -0.08), 9),
  'EX': (LatLng(50.75, -3.51), 57),
  'FK': (LatLng(56.12, -3.95), 53),
  'FY': (LatLng(53.84, -3.02), 9),
  'G': (LatLng(55.88, -4.26), 19),
  'GL': (LatLng(51.78, -2.24), 26),
  'GU': (LatLng(51.23, -0.66), 20),
  'HA': (LatLng(51.59, -0.35), 6),
  'HD': (LatLng(53.64, -1.79), 9),
  'HG': (LatLng(54.04, -1.54), 13),
  'HP': (LatLng(51.7, -0.64), 26),
  'HR': (LatLng(52.09, -2.74), 24),
  'HS': (LatLng(57.69, -6.98), 85),
  'HU': (LatLng(53.77, -0.36), 20),
  'HX': (LatLng(53.71, -1.9), 8),
  'IG': (LatLng(51.6, 0.07), 6),
  'IP': (LatLng(52.15, 1.19), 55),
  'IV': (LatLng(57.54, -4.35), 106),
  'KA': (LatLng(55.58, -4.57), 30),
  'KT': (LatLng(51.37, -0.32), 12),
  'KW': (LatLng(58.31, -3.44), 79),
  'KY': (LatLng(56.17, -3.14), 28),
  'L': (LatLng(53.43, -2.94), 20),
  'LA': (LatLng(54.19, -2.87), 28),
  'LD': (LatLng(52.19, -3.37), 26),
  'LE': (LatLng(52.63, -1.13), 29),
  'LL': (LatLng(53.05, -3.75), 59),
  'LN': (LatLng(53.26, -0.34), 41),
  'LS': (LatLng(53.81, -1.55), 15),
  'LU': (LatLng(51.9, -0.49), 12),
  'M': (LatLng(53.49, -2.25), 7),
  'ME': (LatLng(51.35, 0.56), 19),
  'MK': (LatLng(52.03, -0.73), 21),
  'ML': (LatLng(55.77, -3.93), 30),
  'N': (LatLng(51.59, -0.12), 6),
  'NE': (LatLng(55.02, -1.65), 64),
  'NG': (LatLng(53.0, -1.16), 24),
  'NN': (LatLng(52.28, -0.82), 23),
  'NP': (LatLng(51.71, -3.0), 22),
  'NR': (LatLng(52.65, 1.27), 32),
  'NW': (LatLng(51.56, -0.2), 6),
  'OL': (LatLng(53.55, -2.11), 10),
  'OX': (LatLng(51.79, -1.3), 28),
  'PA': (LatLng(55.93, -4.9), 85),
  'PE': (LatLng(52.69, -0.12), 60),
  'PH': (LatLng(56.64, -3.99), 117),
  'PL': (LatLng(50.43, -4.26), 41),
  'PO': (LatLng(50.81, -1.08), 34),
  'PR': (LatLng(53.72, -2.76), 20),
  'RG': (LatLng(51.43, -0.99), 25),
  'RH': (LatLng(51.15, -0.19), 31),
  'RM': (LatLng(51.56, 0.2), 16),
  'S': (LatLng(53.37, -1.44), 22),
  'SA': (LatLng(51.76, -4.04), 54),
  'SE': (LatLng(51.46, -0.01), 9),
  'SG': (LatLng(51.95, -0.15), 19),
  'SK': (LatLng(53.39, -2.14), 13),
  'SL': (LatLng(51.52, -0.66), 13),
  'SM': (LatLng(51.36, -0.19), 4),
  'SN': (LatLng(51.51, -1.83), 26),
  'SO': (LatLng(50.96, -1.39), 19),
  'SP': (LatLng(51.09, -1.86), 31),
  'SR': (LatLng(54.88, -1.39), 13),
  'SS': (LatLng(51.57, 0.63), 14),
  'ST': (LatLng(52.99, -2.16), 22),
  'SW': (LatLng(51.47, -0.17), 7),
  'SY': (LatLng(52.6, -3.04), 72),
  'TA': (LatLng(51.05, -2.97), 22),
  'TD': (LatLng(55.62, -2.57), 38),
  'TF': (LatLng(52.7, -2.48), 22),
  'TN': (LatLng(51.1, 0.36), 40),
  'TQ': (LatLng(50.4, -3.64), 21),
  'TR': (LatLng(50.24, -5.23), 81),
  'TS': (LatLng(54.56, -1.21), 16),
  'TW': (LatLng(51.46, -0.38), 12),
  'UB': (LatLng(51.53, -0.42), 8),
  'W': (LatLng(51.51, -0.22), 8),
  'WA': (LatLng(53.39, -2.63), 20),
  'WC': (LatLng(51.52, -0.12), 0),
  'WD': (LatLng(51.68, -0.39), 8),
  'WF': (LatLng(53.68, -1.47), 15),
  'WN': (LatLng(53.53, -2.64), 9),
  'WR': (LatLng(52.18, -2.2), 29),
  'WS': (LatLng(52.63, -1.97), 14),
  'WV': (LatLng(52.59, -2.17), 16),
  'YO': (LatLng(54.06, -0.84), 43),
  'ZE': (LatLng(60.12, -1.23), 26),
};

/// How far outside its area's radius a delivery office may still be.
const int _marginKm = 30;

/// The statuses in which a parcel is close to its destination. Not
/// return_to_sender, which happens at the other end.
const Set<String> _nearDestination = {
  'delivered',
  'out_for_delivery',
  'available_for_pickup',
};

/// The status to judge [event] by: that of a later scan at the same place when
/// that one is near the destination, so one office is never pinned twice.
String statusAtPlace(TrackEvent event, List<TrackEvent> journey) {
  for (final e in journey) {
    if (e.locationLabel == event.locationLabel &&
        _nearDestination.contains(e.status)) {
      return e.status;
    }
  }
  return event.status;
}

/// Corrects where a scan was located, using the shipment it belongs to.
///
/// "Mount Pleasant W DO" is in London, but the map service finds a bus stand in
/// Swansea. A parcel delivered to W1U was not in Swansea, so that answer is
/// replaced by the middle of the destination's postcode area. Scans earlier in
/// the journey can be anywhere and are left alone.
LatLng? checkAgainstDestination(LatLng? found, String status, Object? toAddress) {
  if (!_nearDestination.contains(status) || toAddress is! Map) return found;
  if ((toAddress['country'] ?? '').toString().trim().toUpperCase() != 'GB') {
    return found;
  }
  final zip = (toAddress['zip'] ?? '').toString().trim().toUpperCase();
  final area = _areas[RegExp(r'^([A-Z]{1,2})\d').firstMatch(zip)?.group(1)];
  if (area == null) return found;
  final (centre, radius) = area;
  if (found == null) return centre;
  final km = const Distance().as(LengthUnit.Kilometer, centre, found);
  return km > radius + _marginKm ? centre : found;
}
