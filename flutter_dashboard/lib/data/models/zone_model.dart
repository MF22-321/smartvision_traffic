class ZoneModel {
  final String id;
  final String cameraId;
  final String zoneName;
  final String zoneType;
  final List<Map<String, double>> polygonPoints;
  final int violationThresholdSeconds;
  final List<String> allowedVehicleTypes;

  ZoneModel({
    required this.id,
    required this.cameraId,
    required this.zoneName,
    required this.zoneType,
    required this.polygonPoints,
    required this.violationThresholdSeconds,
    required this.allowedVehicleTypes,
  });
}
