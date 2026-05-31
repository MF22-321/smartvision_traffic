class RecommendationModel {
  final String locationName;
  final String dominantViolationType;
  final int totalViolations;
  final String riskLevel;
  final String recommendationAction;
  final String recommendationReason;

  RecommendationModel({
    required this.locationName,
    required this.dominantViolationType,
    required this.totalViolations,
    required this.riskLevel,
    required this.recommendationAction,
    required this.recommendationReason,
  });
}
