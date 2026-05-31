import 'package:flutter_dashboard/data/models/violation_model.dart';
import 'package:flutter_dashboard/data/services/demo_data_service.dart';

class ViolationService {
  final DemoDataService demoData;

  const ViolationService({this.demoData = const DemoDataService()});

  Future<List<ViolationModel>> fetchViolations() async {
    return demoData.violations;
  }
}
