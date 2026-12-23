import 'demo_fixtures.dart';
import 'easypost_api.dart';

/// In-process EasyPost stand-in for Play review and screenshots.
///
/// The same review code as the phone companion, but the tablet never talks to
/// the pairing proxy: reviewers get invented shipments, not a live account.
class DemoEasyPostApi extends EasyPostApi {
  DemoEasyPostApi() : super(apiKey: 'EZTK_demo_review');

  static const key = 'EZTK_demo_review';

  @override
  Future<Map<String, dynamic>> get(String path,
      {Map<String, String>? query}) async {
    if (path.startsWith('/')) path = path.substring(1);
    final collection = path.split('/').first;
    final items = _collection(collection);
    return {collection: items, 'has_more': false};
  }

  @override
  Future<List<Map<String, dynamic>>> list(String collection) async =>
      _collection(collection);

  @override
  Future<Map<String, dynamic>> post(
      String path, Map<String, dynamic> body) async {
    if (path == '/addresses') {
      final address = Map<String, dynamic>.from(
          (body['address'] as Map?) ?? const {});
      address['id'] = 'adr_demo';
      address['verifications'] = {
        'delivery': {'success': true, 'errors': <dynamic>[]},
      };
      return address;
    }
    if (path == '/shipments') {
      return {
        'id': 'shp_demo_new',
        'rates': [
          {
            'id': 'rate_demo_1',
            'carrier': 'USPS',
            'service': 'Priority',
            'rate': '8.40',
            'currency': 'USD',
            'est_delivery_days': 2,
          },
          {
            'id': 'rate_demo_2',
            'carrier': 'USPS',
            'service': 'GroundAdvantage',
            'rate': '5.10',
            'currency': 'USD',
            'est_delivery_days': 5,
          },
        ],
      };
    }
    if (path.endsWith('/buy') && path.contains('/shipments/')) {
      return {
        'id': 'shp_demo_new',
        'tracking_code': 'EZ1000000001',
        'postage_label': {
          'label_url':
              'https://easypost-files.s3.us-west-2.amazonaws.com/files/postage_label/demo.png',
        },
        'rates': [
          {
            'id': 'rate_demo_1',
            'carrier': 'USPS',
            'service': 'Priority',
            'rate': '8.40',
            'currency': 'USD',
            'est_delivery_days': 2,
          },
        ],
      };
    }
    if (path == '/batches') {
      final shipments = ((body['batch'] as Map?)?['shipments'] as List?) ??
          const [];
      return {
        'id': 'batch_demo',
        'state': 'created',
        'num_shipments': shipments.length,
        'shipments': shipments,
      };
    }
    if (path.contains('/batches/') && path.endsWith('/buy')) {
      return {'id': 'batch_demo', 'state': 'purchased'};
    }
    return <String, dynamic>{};
  }

  List<Map<String, dynamic>> _collection(String name) => switch (name) {
        'trackers' => demoTrackers,
        'shipments' => demoShipments,
        'insurances' => demoInsurances,
        'claims' => demoClaims,
        'pickups' => demoPickups,
        'scan_forms' => demoScanForms,
        'batches' => const [
            {
              'id': 'batch_demo',
              'state': 'purchased',
              'num_shipments': 2,
            }
          ],
        _ => const [],
      };
}
