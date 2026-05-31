import 'package:flutter_dashboard/data/services/demo_data_service.dart';

class AnalyticsService {
  final DemoDataService demoData;

  const AnalyticsService({this.demoData = const DemoDataService()});

  Future<Map<String, int>> fetchSummary() async {
    final violations = demoData.violations;
    return {
      'total_violation_today': violations.length,
      'active_cameras': demoData.cameras.where((camera) => camera.status == 'active').length,
      'high_risk_locations': demoData.hotspots.where((hotspot) => hotspot.riskLevel == 'high').length,
    };
  }
}
