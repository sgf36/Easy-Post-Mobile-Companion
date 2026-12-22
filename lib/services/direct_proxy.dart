import 'easypost_api.dart';
import 'pairing_store.dart';
import 'proxy_client.dart';

/// [ProxyClient] that calls EasyPost with the tablet's own key.
///
/// Existing Track/History/Pickup screens already speak this type. The dummy
/// [PairingCredentials] are ignored; the key is on [api].
class DirectProxyClient extends ProxyClient {
  DirectProxyClient(this.api) : super.direct();

  final EasyPostApi api;

  @override
  Future<List<Map<String, dynamic>>> getTrackers(PairingCredentials c) =>
      api.list('trackers');

  @override
  Future<List<Map<String, dynamic>>> getShipments(PairingCredentials c) =>
      api.list('shipments');

  @override
  Future<List<Map<String, dynamic>>> getInsurances(PairingCredentials c) =>
      api.list('insurances');

  @override
  Future<List<Map<String, dynamic>>> getClaims(PairingCredentials c) =>
      api.list('claims');

  @override
  Future<List<Map<String, dynamic>>> getPickups(PairingCredentials c) =>
      api.list('pickups');

  @override
  Future<List<Map<String, dynamic>>> getScanForms(PairingCredentials c) =>
      api.list('scan_forms');

  @override
  Future<Map<String, dynamic>> cancelPickup(PairingCredentials c, String id) =>
      api.post('/pickups/$id/cancel', const {});
}
