import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dashboard/data/services/analytics_service.dart';
import 'package:flutter_dashboard/data/services/camera_service.dart';
import 'package:flutter_dashboard/data/services/recommendation_service.dart';
import 'package:flutter_dashboard/data/services/violation_service.dart';

final cameraServiceProvider = Provider((ref) => const CameraService());
final violationServiceProvider = Provider((ref) => const ViolationService());
final analyticsServiceProvider = Provider((ref) => const AnalyticsService());
final recommendationServiceProvider = Provider((ref) => const RecommendationService());
