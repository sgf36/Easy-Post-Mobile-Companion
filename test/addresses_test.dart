import 'package:easypost_mobile_companion/services/addresses.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('delivery is verified only when success is true', () {
    expect(deliveryVerified({}), isFalse);
    expect(
      deliveryVerified({
        'verifications': {
          'delivery': {'success': false}
        }
      }),
      isFalse,
    );
    expect(
      deliveryVerified({
        'verifications': {
          'delivery': {'success': true}
        }
      }),
      isTrue,
    );
  });

  test('delivery messages include the suggestion', () {
    final messages = deliveryMessages({
      'verifications': {
        'delivery': {
          'success': false,
          'errors': [
            {'message': 'House number is invalid', 'suggestion': '14'},
          ],
        }
      }
    });
    expect(messages.single, contains('House number is invalid'));
    expect(messages.single, contains('14'));
  });
}
