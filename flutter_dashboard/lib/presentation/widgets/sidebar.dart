import 'package:flutter/material.dart';
import 'package:flutter_dashboard/routes/app_routes.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    final currentRoute = ModalRoute.of(context)?.settings.name;

    return Material(
      color: const Color(0xFF141B21),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Text(
                'SmartVision\nTraffic AI',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
              ),
            ),
          ),
          _NavItem(
            icon: Icons.dashboard_outlined,
            title: 'Dashboard',
            route: AppRoutes.dashboard,
            selected: currentRoute == AppRoutes.dashboard,
          ),
          _NavItem(
            icon: Icons.videocam_outlined,
            title: 'Live Monitoring',
            route: AppRoutes.liveMonitoring,
            selected: currentRoute == AppRoutes.liveMonitoring,
          ),
          _NavItem(
            icon: Icons.assignment_outlined,
            title: 'Violations',
            route: AppRoutes.violations,
            selected: currentRoute == AppRoutes.violations,
          ),
          _NavItem(
            icon: Icons.map_outlined,
            title: 'Heatmap',
            route: AppRoutes.heatmap,
            selected: currentRoute == AppRoutes.heatmap,
          ),
          _NavItem(
            icon: Icons.bar_chart_outlined,
            title: 'Analytics',
            route: AppRoutes.analytics,
            selected: currentRoute == AppRoutes.analytics,
          ),
          _NavItem(
            icon: Icons.lightbulb_outline,
            title: 'Recommendations',
            route: AppRoutes.recommendations,
            selected: currentRoute == AppRoutes.recommendations,
          ),
          _NavItem(
            icon: Icons.summarize_outlined,
            title: 'Executive Summary',
            route: AppRoutes.executiveSummary,
            selected: currentRoute == AppRoutes.executiveSummary,
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String route;
  final bool selected;

  const _NavItem({
    required this.icon,
    required this.title,
    required this.route,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      selected: selected,
      selectedTileColor: const Color(0xFF20323A),
      selectedColor: const Color(0xFF31C6C7),
      onTap: () {
        if (ModalRoute.of(context)?.settings.name != route) {
          Navigator.of(context).pushReplacementNamed(route);
        }
      },
    );
  }
}
