class CameraModel {
  final String id;
  final String cameraName;
  final String locationName;
  final double? latitude;
  final double? longitude;
  final String? streamUrl;
  final String status;

  const CameraModel({
    required this.id,
    required this.cameraName,
    required this.locationName,
    this.latitude,
    this.longitude,
    this.streamUrl,
    this.status = 'active',
  });

  factory CameraModel.fromJson(Map<String, dynamic> json) {
    return CameraModel(
      id: json['id'] as String,
      cameraName: json['camera_name'] as String,
      locationName: json['location_name'] as String,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      streamUrl: json['stream_url'] as String?,
      status: json['status'] as String? ?? 'active',
    );
  }
}
