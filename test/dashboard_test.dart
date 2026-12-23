import 'package:easypost_mobile_companion/services/dashboard.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('counts open trackers and recent problems', () {
    final now = DateTime.utc(2026, 12, 22);
    final summary = buildDashboardSummary(
      now: now,
      mode: 'test',
      shipments: [
        {
          'id': 'shp_1',
          'tracking_code': 'EZ1',
          'status': 'pre_transit',
          'selected_rate': {'rate': '5.00', 'currency': 'GBP', 'carrier': 'RM'},
        },
      ],
      trackers: [
        {'id': 'trk_1', 'status': 'in_transit', 'updated_at': '2026-12-21T00:00:00Z'},
        {'id': 'trk_2', 'status': 'failure', 'updated_at': '2026-12-20T00:00:00Z'},
        {
          'id': 'trk_old',
          'status': 'error',
          'updated_at': '2025-01-01T00:00:00Z',
        },
      ],
    );
    expect(summary.shipmentCount, 1);
    expect(summary.openTrackers, 1);
    expect(summary.problems.map((p) => p['id']), ['trk_2']);
    expect(summary.spend.count, 1);
  });
}
