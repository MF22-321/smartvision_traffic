import 'package:flutter_dashboard/data/models/camera_model.dart';
import 'package:flutter_dashboard/data/models/hotspot_model.dart';
import 'package:flutter_dashboard/data/models/recommendation_model.dart';
import 'package:flutter_dashboard/data/models/violation_model.dart';

class DemoDataService {
  const DemoDataService();

  List<CameraModel> get cameras => const [
        CameraModel(
          id: 'cam-pasar-minggu-01',
          cameraName: 'Cam-Pasar-Minggu-01',
          locationName: 'Pasar Minggu',
          latitude: -6.2725,
          longitude: 106.8206,
          streamUrl: 'rtsp://example.com/pasar_minggu',
          status: 'active',
        ),
        CameraModel(
          id: 'cam-dukuh-atas-01',
          cameraName: 'Cam-Dukuh-Atas-01',
          locationName: 'Dukuh Atas',
          latitude: -6.2001,
          longitude: 106.8223,
          streamUrl: 'rtsp://example.com/dukuh_atas',
          status: 'active',
        ),
        CameraModel(
          id: 'cam-blok-m-01',
          cameraName: 'Cam-Blok-M-01',
          locationName: 'Blok M',
          latitude: -6.2314,
          longitude: 106.8001,
          streamUrl: 'rtsp://example.com/blok_m',
          status: 'maintenance',
        ),
      ];

  List<ViolationModel> get violations => [
        ViolationModel(
          id: 'vio-001',
          vehicleType: 'car',
          violationType: 'ILLEGAL_PARKING',
          locationName: 'Pasar Minggu',
          plateNumber: 'B 1234 XYZ',
          durationSeconds: 122,
          detectedAt: DateTime.now().subtract(const Duration(minutes: 35)),
          evidenceImageUrl: 'https://placehold.co/960x540?text=Evidence',
          confidenceScore: 0.93,
          status: 'VERIFIED',
        ),
        ViolationModel(
          id: 'vio-002',
          vehicleType: 'motorcycle',
          violationType: 'BUS_LANE_VIOLATION',
          locationName: 'Dukuh Atas',
          plateNumber: 'UNKNOWN_PLATE',
          durationSeconds: 18,
          detectedAt: DateTime.now().subtract(const Duration(hours: 1)),
          evidenceImageUrl: 'https://placehold.co/960x540?text=Evidence',
          confidenceScore: 0.88,
        ),
        ViolationModel(
          id: 'vio-003',
          vehicleType: 'truck',
          violationType: 'BICYCLE_LANE_VIOLATION',
          locationName: 'Blok M',
          plateNumber: 'B 7788 CD',
          durationSeconds: 27,
          detectedAt: DateTime.now().subtract(const Duration(hours: 2)),
          evidenceImageUrl: 'https://placehold.co/960x540?text=Evidence',
          confidenceScore: 0.91,
          status: 'VERIFIED',
        ),
      ];

  List<HotspotModel> get hotspots => [
        HotspotModel(
          locationName: 'Pasar Minggu',
          latitude: -6.2725,
          longitude: 106.8206,
          violationType: 'ILLEGAL_PARKING',
          totalViolations: 18,
          riskLevel: 'high',
        ),
        HotspotModel(
          locationName: 'Dukuh Atas',
          latitude: -6.2001,
          longitude: 106.8223,
          violationType: 'BUS_LANE_VIOLATION',
          totalViolations: 12,
          riskLevel: 'medium',
        ),
        HotspotModel(
          locationName: 'Blok M',
          latitude: -6.2314,
          longitude: 106.8001,
          violationType: 'BICYCLE_LANE_VIOLATION',
          totalViolations: 9,
          riskLevel: 'medium',
        ),
      ];

  List<RecommendationModel> get recommendations => [
        RecommendationModel(
          locationName: 'Pasar Minggu',
          dominantViolationType: 'ILLEGAL_PARKING',
          totalViolations: 18,
          riskLevel: 'high',
          recommendationAction: 'Install ETLE camera',
          recommendationReason: 'Pelanggaran tinggi dan berulang di no parking zone.',
        ),
        RecommendationModel(
          locationName: 'Dukuh Atas',
          dominantViolationType: 'BUS_LANE_VIOLATION',
          totalViolations: 12,
          riskLevel: 'medium',
          recommendationAction: 'Deploy officer',
          recommendationReason: 'Pelanggaran terkonsentrasi pada jam sibuk.',
        ),
        RecommendationModel(
          locationName: 'Blok M',
          dominantViolationType: 'BICYCLE_LANE_VIOLATION',
          totalViolations: 9,
          riskLevel: 'medium',
          recommendationAction: 'Adjust road barrier',
          recommendationReason: 'Jalur sepeda membutuhkan pemisahan visual yang lebih kuat.',
        ),
      ];
}
