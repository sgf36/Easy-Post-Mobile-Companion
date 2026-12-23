import 'package:easypost_mobile_companion/services/easypost_api.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test('lists a paginated EasyPost collection', () async {
    var pages = 0;
    final client = MockClient((req) async {
      pages++;
      expect(req.headers['authorization'], startsWith('Basic '));
      if (pages == 1) {
        return http.Response(
          '{"shipments":[{"id":"shp_1"}],"has_more":true}',
          200,
        );
      }
      return http.Response(
        '{"shipments":[{"id":"shp_2"}],"has_more":false}',
        200,
      );
    });
    final api = EasyPostApi(apiKey: 'EZTK_test', httpClient: client);
    final rows = await api.list('shipments');
    expect(rows.map((r) => r['id']), ['shp_1', 'shp_2']);
    expect(pages, 2);
  });

  test('surfaces EasyPost error messages', () async {
    final client = MockClient((req) async => http.Response(
          '{"error":{"message":"Weight is required."}}',
          422,
        ));
    final api = EasyPostApi(apiKey: 'EZTK_test', httpClient: client);
    expect(
      () => api.post('/shipments', const {'shipment': {}}),
      throwsA(isA<Exception>()),
    );
  });
}
