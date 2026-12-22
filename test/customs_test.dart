import 'package:easypost_mobile_companion/services/customs.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('same-country shipments are domestic', () {
    expect(isInternational('GB', 'GB'), isFalse);
    expect(isInternational('gb', 'GB'), isFalse);
    expect(isInternational('', 'US'), isFalse);
  });

  test('different countries need customs', () {
    expect(isInternational('GB', 'US'), isTrue);
  });

  test('currency follows the origin country', () {
    expect(currencyFor('GB'), 'GBP');
    expect(currencyFor('FR'), 'EUR');
    expect(currencyFor('ZZ'), 'USD');
  });

  test('buildCustomsInfo refuses an empty signer', () {
    expect(
      () => buildCustomsInfo(
        items: [
          customsItem(
            description: 'Books',
            quantity: 1,
            value: '12',
            weightOz: 8,
            originCountry: 'GB',
            currency: 'GBP',
          ),
        ],
        customsSigner: '  ',
      ),
      throwsA(isA<ArgumentError>()),
    );
  });

  test('buildCustomsInfo carries the exemption code', () {
    final info = buildCustomsInfo(
      items: [
        customsItem(
          description: 'Books',
          quantity: 1,
          value: '12',
          weightOz: 8,
          originCountry: 'GB',
          currency: 'GBP',
          hsTariffNumber: '4901.99',
        ),
      ],
      customsSigner: 'Spencer Fields',
    );
    expect(info['eel_pfc'], eelPfcExemption);
    expect(info['customs_certify'], isTrue);
    expect((info['customs_items'] as List).single['hs_tariff_number'],
        '4901.99');
  });
}
