import 'package:flutter_dashboard/data/models/recommendation_model.dart';
import 'package:flutter_dashboard/data/services/demo_data_service.dart';

class RecommendationService {
  final DemoDataService demoData;

  const RecommendationService({this.demoData = const DemoDataService()});

  Future<List<RecommendationModel>> fetchRecommendations() async {
    return demoData.recommendations;
  }
}
