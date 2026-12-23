import '../models/spend_report.dart';

const problemWindowDays = 30;
const recentShipmentCount = 5;

const _problemStatuses = {
  'error',
  'failure',
  'return_to_sender',
};

const _terminalStatuses = {
  'delivered',
  'cancelled',
  'canceled',
  'return_to_sender',
  'failure',
  'error',
};

bool isProblemStatus(String? status) =>
    _problemStatuses.contains((status ?? '').toLowerCase());

bool isTerminalStatus(String? status) =>
    _terminalStatuses.contains((status ?? '').toLowerCase());

class DashboardSummary {
  final String mode;
  final int shipmentCount;
  final int trackerCount;
  final int openTrackers;
  final List<Map<String, dynamic>> problems;
  final List<Map<String, dynamic>> recentShipments;
  final SpendReport spend;

  const DashboardSummary({
    required this.mode,
    required this.shipmentCount,
    required this.trackerCount,
    required this.openTrackers,
    required this.problems,
    required this.recentShipments,
    required this.spend,
  });

  bool get isEmpty => shipmentCount == 0 && trackerCount == 0;
}

DashboardSummary buildDashboardSummary({
  required List<Map<String, dynamic>> shipments,
  required List<Map<String, dynamic>> trackers,
  required String mode,
  DateTime? now,
}) {
  final cutoff = (now ?? DateTime.now().toUtc())
      .subtract(const Duration(days: problemWindowDays));
  final problems = <Map<String, dynamic>>[];
  for (final t in trackers) {
    if (!isProblemStatus(t['status']?.toString())) continue;
    final seen = DateTime.tryParse(
        (t['updated_at'] ?? t['created_at'] ?? '').toString());
    if (seen != null && seen.isBefore(cutoff)) continue;
    problems.add(t);
  }
  return DashboardSummary(
    mode: mode,
    shipmentCount: shipments.length,
    trackerCount: trackers.length,
    openTrackers: trackers.where((t) => !isTerminalStatus(t['status']?.toString())).length,
    problems: problems,
    recentShipments: shipments.take(recentShipmentCount).toList(),
    spend: buildSpendReport(shipments),
  );
}
