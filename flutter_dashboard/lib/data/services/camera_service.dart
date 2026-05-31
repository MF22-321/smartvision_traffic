import 'package:flutter_dashboard/data/models/camera_model.dart';
import 'package:flutter_dashboard/data/services/demo_data_service.dart';

class CameraService {
  final DemoDataService demoData;

  const CameraService({this.demoData = const DemoDataService()});

  Future<List<CameraModel>> fetchCameras() async {
    return demoData.cameras;
  }
}
