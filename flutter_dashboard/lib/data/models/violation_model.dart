class ViolationModel {
  final String id;
  final String vehicleType;
  final String violationType;
  final String locationName;
  final String? plateNumber;
  final int durationSeconds;
  final DateTime detectedAt;
  final String? evidenceImageUrl;
  final double confidenceScore;
  final String status;

  ViolationModel({
    required this.id,
    required this.vehicleType,
    required this.violationType,
    required this.locationName,
    this.plateNumber,
    required this.durationSeconds,
    required this.detectedAt,
    this.evidenceImageUrl,
    this.confidenceScore = 0,
    this.status = 'PENDING',
  });

  factory ViolationModel.fromJson(Map<String, dynamic> json) {
    return ViolationModel(
      id: json['id'] as String,
      vehicleType: json['vehicle_type'] as String,
      violationType: json['violation_type'] as String,
      locationName: json['location_name'] as String,
      plateNumber: json['plate_number'] as String?,
      durationSeconds: json['duration_seconds'] as int? ?? 0,
      detectedAt: DateTime.tryParse(json['start_time'] as String? ?? '') ?? DateTime.now(),
      evidenceImageUrl: json['evidence_image_url'] as String?,
      confidenceScore: (json['confidence_score'] as num?)?.toDouble() ?? 0,
      status: json['status'] as String? ?? 'PENDING',
    );
  }
}
