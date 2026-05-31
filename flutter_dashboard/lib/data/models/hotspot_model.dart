class HotspotModel {
  final String locationName;
  final double latitude;
  final double longitude;
  final String violationType;
  final int totalViolations;
  final String riskLevel;

  HotspotModel({
    required this.locationName,
    required this.latitude,
    required this.longitude,
    required this.violationType,
    required this.totalViolations,
    required this.riskLevel,
  });
}
