/// Customs declarations for international shipments.
///
/// Desktop equivalent: `app/core/customs.py`. Same identifiers so a second
/// caller cannot quietly skip the declaration (that is how batch used to fail
/// at purchase with the carrier's "at least one item per package").
const eelPfcExemption = 'NOEEI 30.37(a)';

const currencyByCountry = <String, String>{
  'GB': 'GBP',
  'US': 'USD',
  'CA': 'CAD',
  'AU': 'AUD',
  'NZ': 'NZD',
  'CH': 'CHF',
  'JP': 'JPY',
  'CN': 'CNY',
  'IN': 'INR',
  'SG': 'SGD',
  'SE': 'SEK',
  'NO': 'NOK',
  'DK': 'DKK',
  'PL': 'PLN',
  'MX': 'MXN',
  'BR': 'BRL',
  'ZA': 'ZAR',
  'AE': 'AED',
  'HK': 'HKD',
  'KR': 'KRW',
  'AT': 'EUR',
  'BE': 'EUR',
  'CY': 'EUR',
  'EE': 'EUR',
  'FI': 'EUR',
  'FR': 'EUR',
  'DE': 'EUR',
  'GR': 'EUR',
  'IE': 'EUR',
  'IT': 'EUR',
  'LV': 'EUR',
  'LT': 'EUR',
  'LU': 'EUR',
  'MT': 'EUR',
  'NL': 'EUR',
  'PT': 'EUR',
  'SK': 'EUR',
  'SI': 'EUR',
  'ES': 'EUR',
  'HR': 'EUR',
};

String currencyFor(String? country) =>
    currencyByCountry[(country ?? '').toUpperCase()] ?? 'USD';

bool isInternational(String? fromCountry, String? toCountry) {
  if (fromCountry == null ||
      toCountry == null ||
      fromCountry.trim().isEmpty ||
      toCountry.trim().isEmpty) {
    return false;
  }
  return fromCountry.trim().toUpperCase() != toCountry.trim().toUpperCase();
}

Map<String, dynamic> customsItem({
  required String description,
  required int quantity,
  required String value,
  required double weightOz,
  required String originCountry,
  required String currency,
  String hsTariffNumber = '',
}) {
  final item = <String, dynamic>{
    'description': description,
    'quantity': quantity,
    'value': value,
    'weight': weightOz,
    'origin_country': originCountry.toUpperCase(),
    'currency': currency,
  };
  if (hsTariffNumber.isNotEmpty) {
    item['hs_tariff_number'] = hsTariffNumber;
    item['code'] = hsTariffNumber;
  }
  return item;
}

Map<String, dynamic> buildCustomsInfo({
  required List<Map<String, dynamic>> items,
  required String customsSigner,
  String contentsType = 'merchandise',
  String restrictionType = 'none',
  String nonDeliveryOption = 'return',
}) {
  if (items.isEmpty) {
    throw ArgumentError('no_customs_items');
  }
  if (customsSigner.trim().isEmpty) {
    throw ArgumentError('missing_signer_or_certify');
  }
  return {
    'contents_type': contentsType,
    'restriction_type': restrictionType,
    'non_delivery_option': nonDeliveryOption,
    'customs_certify': true,
    'customs_signer': customsSigner.trim(),
    'customs_items': items,
    'eel_pfc': eelPfcExemption,
  };
}
