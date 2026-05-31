import 'package:flutter/material.dart';
import 'package:flutter_dashboard/presentation/pages/analytics/analytics_page.dart';
import 'package:flutter_dashboard/presentation/pages/dashboard/dashboard_page.dart';
import 'package:flutter_dashboard/presentation/pages/executive_summary/executive_summary_page.dart';
import 'package:flutter_dashboard/presentation/pages/heatmap/heatmap_page.dart';
import 'package:flutter_dashboard/presentation/pages/live_monitoring/live_monitoring_page.dart';
import 'package:flutter_dashboard/presentation/pages/login/login_page.dart';
import 'package:flutter_dashboard/presentation/pages/recommendation/recommendation_page.dart';
import 'package:flutter_dashboard/presentation/pages/violations/violations_page.dart';
import 'package:flutter_dashboard/routes/app_routes.dart';

class SmartVisionApp extends StatelessWidget {
  const SmartVisionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartVision Traffic AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF101418),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00A6A6),
          brightness: Brightness.dark,
          primary: const Color(0xFF00A6A6),
          secondary: const Color(0xFFE7B10A),
          tertiary: const Color(0xFFE54B4B),
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF182027),
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF202A32),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      initialRoute: AppRoutes.dashboard,
      routes: {
        AppRoutes.login: (_) => const LoginPage(),
        AppRoutes.dashboard: (_) => const DashboardPage(),
        AppRoutes.liveMonitoring: (_) => const LiveMonitoringPage(),
        AppRoutes.violations: (_) => const ViolationsPage(),
        AppRoutes.heatmap: (_) => const HeatmapPage(),
        AppRoutes.analytics: (_) => const AnalyticsPage(),
        AppRoutes.recommendations: (_) => const RecommendationPage(),
        AppRoutes.executiveSummary: (_) => const ExecutiveSummaryPage(),
      },
    );
  }
}
