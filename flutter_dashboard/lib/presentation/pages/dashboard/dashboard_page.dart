import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_dashboard/core/config/cctv_camera_config.dart';
import 'package:flutter_dashboard/routes/app_routes.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  static const _bg = Color(0xFF06111D);
  static const _panel = Color(0xFF0B1A2A);
  static const _panel2 = Color(0xFF0E2235);
  static const _line = Color(0xFF1E3348);
  static const _muted = Color(0xFF9AA8B8);
  static const _blue = Color(0xFF2AA8FF);
  static const _purple = Color(0xFF8B5CFF);
  static const _red = Color(0xFFFF4D4F);
  static const _orange = Color(0xFFFFA31A);
  static const _green = Color(0xFF45E586);

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final compact = width < 1180;

    return Scaffold(
      backgroundColor: _bg,
      body: Row(
        children: [
          if (!compact) const _DashboardSidebar(),
          Expanded(
            child: Column(
              children: [
                _TopBar(compact: compact),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
                    child: compact
                        ? const _CompactDashboard()
                        : const _WideDashboard(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WideDashboard extends StatelessWidget {
  const _WideDashboard();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Row(
          children: [
            Expanded(
              child: _KpiCard(
                title: 'TOTAL VIOLATION TODAY',
                value: '124',
                delta: '+18% dari kemarin',
                color: DashboardPage._purple,
                icon: Icons.timeline,
                chart: [18, 26, 31, 44, 39, 62, 45],
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _KpiCard(
                title: 'ILLEGAL PARKING',
                value: '65',
                delta: '+22% dari kemarin',
                color: DashboardPage._red,
                icon: Icons.local_parking,
                chart: [12, 18, 16, 28, 20, 36, 24],
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _KpiCard(
                title: 'BUS LANE VIOLATION',
                value: '42',
                delta: '+15% dari kemarin',
                color: DashboardPage._orange,
                icon: Icons.directions_bus,
                chart: [10, 19, 22, 34, 23, 30, 18],
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _KpiCard(
                title: 'BICYCLE LANE VIOLATION',
                value: '17',
                delta: '-5% dari kemarin',
                color: DashboardPage._green,
                icon: Icons.pedal_bike,
                chart: [5, 10, 9, 18, 11, 24, 16],
              ),
            ),
            SizedBox(width: 12),
            Expanded(child: _CameraKpi()),
          ],
        ),
        const SizedBox(height: 14),
        const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 6, child: _CctvPanel()),
            SizedBox(width: 14),
            Expanded(flex: 4, child: _RecentViolationsPanel()),
            SizedBox(width: 14),
            Expanded(flex: 5, child: _RightChartsColumn()),
          ],
        ),
        const SizedBox(height: 14),
        const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 6, child: _HeatmapPanel()),
            SizedBox(width: 14),
            Expanded(flex: 4, child: _HotspotPanel()),
            SizedBox(width: 14),
            Expanded(flex: 5, child: _RecommendationPanel()),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          'SmartVision Traffic AI (C) 2026 - Dinas Perhubungan DKI Jakarta',
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.34),
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class _CompactDashboard extends StatelessWidget {
  const _CompactDashboard();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            SizedBox(
              width: 260,
              child: _KpiCard(
                title: 'TOTAL VIOLATION TODAY',
                value: '124',
                delta: '+18% dari kemarin',
                color: DashboardPage._purple,
                icon: Icons.timeline,
                chart: [18, 26, 31, 44, 39, 62, 45],
              ),
            ),
            SizedBox(
              width: 260,
              child: _KpiCard(
                title: 'ILLEGAL PARKING',
                value: '65',
                delta: '+22% dari kemarin',
                color: DashboardPage._red,
                icon: Icons.local_parking,
                chart: [12, 18, 16, 28, 20, 36, 24],
              ),
            ),
            SizedBox(
              width: 260,
              child: _KpiCard(
                title: 'BUS LANE VIOLATION',
                value: '42',
                delta: '+15% dari kemarin',
                color: DashboardPage._orange,
                icon: Icons.directions_bus,
                chart: [10, 19, 22, 34, 23, 30, 18],
              ),
            ),
            SizedBox(
              width: 260,
              child: _KpiCard(
                title: 'BICYCLE LANE VIOLATION',
                value: '17',
                delta: '-5% dari kemarin',
                color: DashboardPage._green,
                icon: Icons.pedal_bike,
                chart: [5, 10, 9, 18, 11, 24, 16],
              ),
            ),
            SizedBox(width: 260, child: _CameraKpi()),
          ],
        ),
        SizedBox(height: 14),
        _CctvPanel(),
        SizedBox(height: 14),
        _RecentViolationsPanel(),
        SizedBox(height: 14),
        _RightChartsColumn(),
        SizedBox(height: 14),
        _HeatmapPanel(),
        SizedBox(height: 14),
        _HotspotPanel(),
        SizedBox(height: 14),
        _RecommendationPanel(),
      ],
    );
  }
}

class _DashboardSidebar extends StatelessWidget {
  const _DashboardSidebar();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 238,
      decoration: const BoxDecoration(
        color: Color(0xFF071525),
        border: Border(right: BorderSide(color: DashboardPage._line)),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 18, 24),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [Color(0xFF22C5FF), Color(0xFF345DFF)],
                    ),
                  ),
                  child: const Icon(Icons.visibility, color: Colors.black87),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'SmartVision',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        'Traffic AI',
                        style: TextStyle(
                          color: DashboardPage._blue,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              children: const [
                _SideItem(
                  icon: Icons.home_rounded,
                  label: 'Dashboard',
                  route: AppRoutes.dashboard,
                  active: true,
                ),
                _SideItem(
                  icon: Icons.videocam_outlined,
                  label: 'Live Monitoring',
                  route: AppRoutes.liveMonitoring,
                ),
                _SideItem(
                  icon: Icons.assignment_outlined,
                  label: 'Violations',
                  route: AppRoutes.violations,
                ),
                _SideItem(
                  icon: Icons.location_on_outlined,
                  label: 'Heatmap',
                  route: AppRoutes.heatmap,
                ),
                _SideItem(
                  icon: Icons.bar_chart_outlined,
                  label: 'Analytics',
                  route: AppRoutes.analytics,
                ),
                _SideItem(
                  icon: Icons.lightbulb_outline,
                  label: 'Recommendations',
                  route: AppRoutes.recommendations,
                ),
                _SideItem(
                  icon: Icons.description_outlined,
                  label: 'Executive Summary',
                  route: AppRoutes.executiveSummary,
                ),
                SizedBox(height: 18),
                Divider(color: DashboardPage._line),
                _SideItem(icon: Icons.camera_alt_outlined, label: 'Cameras'),
                _SideItem(icon: Icons.grid_view_outlined, label: 'Zones'),
                _SideItem(icon: Icons.people_outline, label: 'Users'),
                _SideItem(icon: Icons.settings_outlined, label: 'Settings'),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.all(14),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: DashboardPage._line),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.shield_outlined,
                  color: DashboardPage._blue,
                  size: 34,
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'DISHUB',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                      Text(
                        'DKI JAKARTA',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        'Smart City Initiative',
                        style: TextStyle(
                          color: DashboardPage._muted,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SideItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? route;
  final bool active;

  const _SideItem({
    required this.icon,
    required this.label,
    this.route,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        gradient: active
            ? const LinearGradient(
                colors: [Color(0xFF365DFF), Color(0xFF513CFF)],
              )
            : null,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        dense: true,
        minLeadingWidth: 24,
        leading: Icon(
          icon,
          color: active ? Colors.white : DashboardPage._muted,
          size: 20,
        ),
        title: Text(
          label,
          style: TextStyle(
            color: active ? Colors.white : Colors.white.withValues(alpha: 0.76),
            fontSize: 14,
          ),
        ),
        onTap: route == null
            ? null
            : () => Navigator.of(context).pushReplacementNamed(route!),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  final bool compact;

  const _TopBar({required this.compact});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 78,
      padding: EdgeInsets.symmetric(horizontal: compact ? 16 : 26),
      decoration: const BoxDecoration(
        color: Color(0xFF06111D),
        border: Border(bottom: BorderSide(color: DashboardPage._line)),
      ),
      child: Row(
        children: [
          if (compact)
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.menu),
              tooltip: 'Menu',
            )
          else
            const Icon(Icons.menu, color: DashboardPage._muted),
          const SizedBox(width: 24),
          const Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Dashboard Overview',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                ),
                SizedBox(height: 4),
                Text(
                  'Real-time Traffic Enforcement & Behaviour Analysis',
                  style: TextStyle(color: DashboardPage._muted, fontSize: 12),
                ),
              ],
            ),
          ),
          if (!compact) ...[
            const Icon(
              Icons.calendar_today_outlined,
              size: 18,
              color: DashboardPage._muted,
            ),
            const SizedBox(width: 12),
            const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '21 Mei 2026',
                  style: TextStyle(color: DashboardPage._muted, fontSize: 12),
                ),
                Text(
                  '14:30:45',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                ),
              ],
            ),
            const SizedBox(width: 28),
            Container(width: 1, height: 36, color: DashboardPage._line),
            const SizedBox(width: 22),
            Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.notifications_none, size: 24),
                Positioned(
                  right: -6,
                  top: -8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: DashboardPage._red,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      '12',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 26),
            const CircleAvatar(
              radius: 16,
              backgroundColor: Color(0xFFE5E7EB),
              child: Icon(Icons.person, color: Colors.black54, size: 18),
            ),
            const SizedBox(width: 10),
            const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Admin Dishub',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                Text(
                  'Administrator',
                  style: TextStyle(color: DashboardPage._muted, fontSize: 12),
                ),
              ],
            ),
            const SizedBox(width: 10),
            const Icon(Icons.keyboard_arrow_down, color: DashboardPage._muted),
          ],
        ],
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String title;
  final String value;
  final String delta;
  final Color color;
  final IconData icon;
  final List<double> chart;

  const _KpiCard({
    required this.title,
    required this.value,
    required this.delta,
    required this.color,
    required this.icon,
    required this.chart,
  });

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 124,
      gradientColor: color,
      child: Stack(
        children: [
          Positioned(
            right: -8,
            top: -8,
            child: Icon(icon, color: color, size: 54),
          ),
          Positioned(
            right: 10,
            bottom: 10,
            width: 92,
            height: 48,
            child: CustomPaint(
              painter: _SparklinePainter(values: chart, color: color),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: color,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              Text(
                value,
                style: TextStyle(
                  color: color,
                  fontSize: 38,
                  fontWeight: FontWeight.w900,
                  height: 0.95,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                delta,
                style: TextStyle(
                  color: color == DashboardPage._green
                      ? DashboardPage._green
                      : Colors.white.withValues(alpha: 0.76),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CameraKpi extends StatelessWidget {
  const _CameraKpi();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 124,
      gradientColor: DashboardPage._blue,
      child: Stack(
        children: [
          const Positioned(
            right: 2,
            top: 0,
            child: Icon(
              Icons.videocam_outlined,
              color: Color(0xFF4169FF),
              size: 48,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'ACTIVE CAMERAS',
                style: TextStyle(
                  color: DashboardPage._blue,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              Text.rich(
                TextSpan(
                  children: [
                    const TextSpan(
                      text: '7',
                      style: TextStyle(
                        color: DashboardPage._blue,
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    TextSpan(
                      text: ' / ${CctvCameras.all.length}',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Online',
                style: TextStyle(color: DashboardPage._blue, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CctvPanel extends StatelessWidget {
  const _CctvPanel();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 470,
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          _PanelHeader(
            title: 'Live CCTV Monitoring',
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _MiniSelect(label: CctvCameras.primary.displayName),
                const SizedBox(width: 10),
                Icon(
                  Icons.fullscreen,
                  color: Colors.white.withValues(alpha: 0.78),
                  size: 20,
                ),
              ],
            ),
          ),
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                CustomPaint(painter: _CctvPainter()),
                const Positioned(left: 16, top: 14, child: _LiveBadge()),
                const Positioned(
                  left: 82,
                  top: 83,
                  width: 62,
                  height: 84,
                  child: _DetectionBox(
                    label: 'BUS',
                    color: DashboardPage._blue,
                  ),
                ),
                const Positioned(
                  right: 172,
                  top: 85,
                  width: 70,
                  height: 72,
                  child: _DetectionBox(
                    label: 'CAR',
                    color: DashboardPage._green,
                  ),
                ),
                const Positioned(
                  right: 176,
                  bottom: 82,
                  width: 92,
                  height: 94,
                  child: _DetectionBox(
                    label: 'CAR',
                    color: DashboardPage._green,
                  ),
                ),
                const Positioned(
                  right: 62,
                  top: 150,
                  width: 58,
                  height: 88,
                  child: _DetectionBox(
                    label: 'MOTORCYCLE',
                    color: DashboardPage._orange,
                    small: true,
                  ),
                ),
                Positioned(
                  left: 74,
                  top: 166,
                  child: CustomPaint(
                    size: const Size(160, 160),
                    painter: _ZonePainter(),
                  ),
                ),
                const Positioned(
                  left: 112,
                  top: 212,
                  child: Text(
                    'BUS LANE\nZONE',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.w900, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 38,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(CctvCameras.all.length, (index) {
                return Container(
                  width: index == 0 ? 10 : 9,
                  height: index == 0 ? 10 : 9,
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: index == 0
                        ? DashboardPage._blue
                        : Colors.white.withValues(alpha: 0.18),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class _RecentViolationsPanel extends StatelessWidget {
  const _RecentViolationsPanel();

  @override
  Widget build(BuildContext context) {
    const rows = [
      (
        'B 1234 ABC',
        'Illegal Parking',
        'Pasar Minggu',
        '14:29:30',
        '02:15',
        DashboardPage._red,
      ),
      (
        'B 5678 DEF',
        'Bus Lane Violation',
        'Dukuh Atas',
        '14:28:10',
        '01:45',
        DashboardPage._orange,
      ),
      (
        'B 9876 GHI',
        'Bicycle Lane Violation',
        'Blok M',
        '14:27:05',
        '00:40',
        DashboardPage._green,
      ),
      (
        'B 2468 JKL',
        'Illegal Parking',
        'Tanah Abang',
        '14:26:15',
        '03:20',
        DashboardPage._red,
      ),
      (
        'B 1357 MNO',
        'Bus Lane Violation',
        'Kota Tua',
        '14:25:50',
        '00:55',
        DashboardPage._orange,
      ),
    ];

    return _Panel(
      height: 470,
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          const _PanelHeader(title: 'Recent Violations', action: 'Lihat Semua'),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              itemBuilder: (context, index) {
                final row = rows[index];
                return _ViolationRow(
                  plate: row.$1,
                  type: row.$2,
                  location: row.$3,
                  time: row.$4,
                  duration: row.$5,
                  color: row.$6,
                  seed: index,
                );
              },
              separatorBuilder: (_, separatorIndex) => Divider(
                height: 1,
                color: Colors.white.withValues(alpha: 0.07),
              ),
              itemCount: rows.length,
            ),
          ),
          Container(
            height: 42,
            margin: const EdgeInsets.fromLTRB(14, 0, 14, 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: DashboardPage._line),
            ),
            child: const Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Lihat Semua Violations',
                    style: TextStyle(color: DashboardPage._blue, fontSize: 13),
                  ),
                  SizedBox(width: 8),
                  Icon(
                    Icons.arrow_forward,
                    color: DashboardPage._blue,
                    size: 16,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RightChartsColumn extends StatelessWidget {
  const _RightChartsColumn();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [_TrendPanel(), SizedBox(height: 14), _TypePanel()],
    );
  }
}

class _TrendPanel extends StatelessWidget {
  const _TrendPanel();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 300,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Violation Trend (7 Days)',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 16),
          const Row(
            children: [
              _Legend(color: DashboardPage._red, label: 'Illegal Parking'),
              SizedBox(width: 18),
              _Legend(color: DashboardPage._orange, label: 'Bus Lane'),
              SizedBox(width: 18),
              _Legend(color: DashboardPage._green, label: 'Bicycle Lane'),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: CustomPaint(
              painter: _TrendPainter(
                red: [76, 70, 71, 82, 64, 81, 85],
                orange: [37, 40, 36, 52, 36, 56, 51],
                green: [11, 12, 11, 15, 14, 18, 21],
              ),
              child: Container(),
            ),
          ),
          const SizedBox(height: 2),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '15 Mei',
                style: TextStyle(color: DashboardPage._muted, fontSize: 11),
              ),
              Text(
                '16 Mei',
                style: TextStyle(color: DashboardPage._muted, fontSize: 11),
              ),
              Text(
                '17 Mei',
                style: TextStyle(color: DashboardPage._muted, fontSize: 11),
              ),
              Text(
                '18 Mei',
                style: TextStyle(color: DashboardPage._muted, fontSize: 11),
              ),
              Text(
                '19 Mei',
                style: TextStyle(color: DashboardPage._muted, fontSize: 11),
              ),
              Text(
                '20 Mei',
                style: TextStyle(color: DashboardPage._muted, fontSize: 11),
              ),
              Text(
                '21 Mei',
                style: TextStyle(color: DashboardPage._muted, fontSize: 11),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TypePanel extends StatelessWidget {
  const _TypePanel();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 176,
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Violation by Type',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                ),
                Spacer(),
                SizedBox(
                  height: 112,
                  child: CustomPaint(painter: _DonutPainter()),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                _TypeLegend(
                  color: DashboardPage._red,
                  label: 'Illegal Parking',
                  value: '52 (42%)',
                ),
                _TypeLegend(
                  color: DashboardPage._orange,
                  label: 'Bus Lane Violation',
                  value: '35 (28%)',
                ),
                _TypeLegend(
                  color: DashboardPage._green,
                  label: 'Bicycle Lane Violation',
                  value: '17 (14%)',
                ),
                _TypeLegend(
                  color: DashboardPage._purple,
                  label: 'Long Stop Violation',
                  value: '20 (16%)',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeatmapPanel extends StatelessWidget {
  const _HeatmapPanel();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 294,
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          _PanelHeader(
            title: 'Violation Heatmap',
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const _MiniSelect(label: 'All Violation Types'),
                const SizedBox(width: 8),
                InkWell(
                  onTap: () => Navigator.of(
                    context,
                  ).pushReplacementNamed(AppRoutes.heatmap),
                  borderRadius: BorderRadius.circular(6),
                  child: Container(
                    height: 28,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: DashboardPage._blue.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: DashboardPage._blue.withValues(alpha: 0.42),
                      ),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.map_outlined,
                          color: DashboardPage._blue,
                          size: 15,
                        ),
                        SizedBox(width: 6),
                        Text(
                          'Open Map',
                          style: TextStyle(
                            color: DashboardPage._blue,
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () =>
                  Navigator.of(context).pushReplacementNamed(AppRoutes.heatmap),
              child: Stack(
                fit: StackFit.expand,
                children: const [
                  CustomPaint(painter: _MapPainter()),
                  Positioned(
                    left: 114,
                    top: 44,
                    child: _HeatDot(label: 'TANAH ABANG', hot: true),
                  ),
                  Positioned(
                    left: 252,
                    top: 78,
                    child: _HeatDot(label: 'BLOK M'),
                  ),
                  Positioned(
                    right: 126,
                    top: 60,
                    child: _HeatDot(label: 'KOTA TUA', hot: true),
                  ),
                  Positioned(
                    left: 296,
                    bottom: 44,
                    child: _HeatDot(label: 'PASAR MINGGU', hot: true),
                  ),
                  Positioned(right: 44, bottom: 66, child: _MapZoom()),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HotspotPanel extends StatelessWidget {
  const _HotspotPanel();

  @override
  Widget build(BuildContext context) {
    const rows = [
      ('Pasar Minggu', '42', 'High Risk', DashboardPage._red),
      ('Dukuh Atas', '38', 'High Risk', DashboardPage._red),
      ('Blok M', '28', 'Medium Risk', DashboardPage._orange),
      ('Tanah Abang', '22', 'Medium Risk', DashboardPage._orange),
      ('Kota Tua', '18', 'Low Risk', DashboardPage._green),
    ];

    return _Panel(
      height: 294,
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          const _PanelHeader(
            title: 'Top Hotspot Locations',
            action: 'Lihat Semua',
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
              itemCount: rows.length,
              separatorBuilder: (_, separatorIndex) => Divider(
                height: 1,
                color: Colors.white.withValues(alpha: 0.08),
              ),
              itemBuilder: (context, index) {
                final row = rows[index];
                return SizedBox(
                  height: 48,
                  child: Row(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.10),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Center(
                          child: Text(
                            '${index + 1}',
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              row.$1,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 13,
                              ),
                            ),
                            const Text(
                              'Total Violations',
                              style: TextStyle(
                                color: DashboardPage._muted,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        row.$2,
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(width: 22),
                      SizedBox(
                        width: 78,
                        child: Text(
                          row.$3,
                          style: TextStyle(
                            color: row.$4,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _RecommendationPanel extends StatelessWidget {
  const _RecommendationPanel();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 294,
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          const _PanelHeader(
            title: 'Recommendation Summary',
            action: 'Lihat Semua',
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 16),
              child: Row(
                children: const [
                  Expanded(
                    child: _RecommendationCard(
                      location: 'Pasar Minggu',
                      risk: 'High Risk',
                      total: '42',
                      action: 'Install\nETLE Camera',
                      icon: Icons.videocam,
                      color: DashboardPage._red,
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: _RecommendationCard(
                      location: 'Dukuh Atas',
                      risk: 'High Risk',
                      total: '38',
                      action: 'Deploy\nOfficer',
                      icon: Icons.engineering,
                      color: DashboardPage._orange,
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: _RecommendationCard(
                      location: 'Blok M',
                      risk: 'Medium Risk',
                      total: '28',
                      action: 'Increase\nPatrolling',
                      icon: Icons.directions_car,
                      color: DashboardPage._green,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Panel extends StatelessWidget {
  final Widget child;
  final double? height;
  final EdgeInsetsGeometry padding;
  final Color? gradientColor;

  const _Panel({
    required this.child,
    this.height,
    this.padding = const EdgeInsets.all(16),
    this.gradientColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: DashboardPage._line),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            DashboardPage._panel2,
            DashboardPage._panel,
            if (gradientColor != null)
              gradientColor!.withValues(alpha: 0.15)
            else
              DashboardPage._panel,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.20),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _PanelHeader extends StatelessWidget {
  final String title;
  final String? action;
  final Widget? trailing;

  const _PanelHeader({required this.title, this.action, this.trailing});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            if (action != null)
              Text(
                action!,
                style: const TextStyle(
                  color: DashboardPage._blue,
                  fontSize: 12,
                ),
              ),
            ?trailing,
          ],
        ),
      ),
    );
  }
}

class _MiniSelect extends StatelessWidget {
  final String label;

  const _MiniSelect({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 28,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: DashboardPage._line),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: const TextStyle(fontSize: 12)),
          const SizedBox(width: 8),
          const Icon(
            Icons.keyboard_arrow_down,
            size: 16,
            color: DashboardPage._muted,
          ),
        ],
      ),
    );
  }
}

class _LiveBadge extends StatelessWidget {
  const _LiveBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFF08131E),
        borderRadius: BorderRadius.circular(5),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, color: DashboardPage._green, size: 9),
          SizedBox(width: 5),
          Text(
            'LIVE',
            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class _DetectionBox extends StatelessWidget {
  final String label;
  final Color color;
  final bool small;

  const _DetectionBox({
    required this.label,
    required this.color,
    this.small = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(border: Border.all(color: color, width: 2)),
      child: Align(
        alignment: Alignment.topLeft,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: small ? 4 : 6, vertical: 2),
          color: color,
          child: Text(
            label,
            style: TextStyle(
              color: Colors.black,
              fontSize: small ? 7 : 9,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ),
    );
  }
}

class _ViolationRow extends StatelessWidget {
  final String plate;
  final String type;
  final String location;
  final String time;
  final String duration;
  final Color color;
  final int seed;

  const _ViolationRow({
    required this.plate,
    required this.type,
    required this.location,
    required this.time,
    required this.duration,
    required this.color,
    required this.seed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 72,
      child: Row(
        children: [
          Container(
            width: 62,
            height: 52,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: const Color(0xFF1C2B38),
            ),
            child: CustomPaint(
              painter: _VehicleThumbPainter(seed: seed, color: color),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  plate,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 13,
                  ),
                ),
                Text(
                  type,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w800,
                    fontSize: 11,
                  ),
                ),
                Text(
                  location,
                  style: const TextStyle(
                    color: DashboardPage._muted,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                time,
                style: const TextStyle(
                  color: DashboardPage._muted,
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                duration,
                style: TextStyle(color: color, fontWeight: FontWeight.w900),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  final Color color;
  final String label;

  const _Legend({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 14,
          height: 5,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        const SizedBox(width: 7),
        Text(label, style: const TextStyle(fontSize: 11)),
      ],
    );
  }
}

class _TypeLegend extends StatelessWidget {
  final Color color;
  final String label;
  final String value;

  const _TypeLegend({
    required this.color,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Container(
            width: 11,
            height: 11,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(label, style: const TextStyle(fontSize: 11))),
          Text(
            value,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _HeatDot extends StatelessWidget {
  final String label;
  final bool hot;

  const _HeatDot({required this.label, this.hot = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: hot ? 54 : 42,
          height: hot ? 54 : 42,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                Colors.white,
                DashboardPage._red,
                DashboardPage._orange.withValues(alpha: 0.45),
                Colors.transparent,
              ],
            ),
          ),
          child: const Icon(Icons.videocam, color: Colors.black87, size: 20),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800),
        ),
      ],
    );
  }
}

class _MapZoom extends StatelessWidget {
  const _MapZoom();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(4),
      ),
      child: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 26,
            child: Icon(Icons.add, color: Colors.black, size: 18),
          ),
          Divider(height: 1, color: Colors.black26),
          SizedBox(
            height: 26,
            child: Icon(Icons.remove, color: Colors.black, size: 18),
          ),
        ],
      ),
    );
  }
}

class _RecommendationCard extends StatelessWidget {
  final String location;
  final String risk;
  final String total;
  final String action;
  final IconData icon;
  final Color color;

  const _RecommendationCard({
    required this.location,
    required this.risk,
    required this.total,
    required this.action,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.65)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            location,
            style: TextStyle(color: color, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          Text(
            risk,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Spacer(),
          const Text(
            'Total Violations',
            style: TextStyle(color: DashboardPage._muted, fontSize: 11),
          ),
          Text(
            total,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
          ),
          const Spacer(),
          Row(
            children: [
              Icon(icon, color: color, size: 28),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  action,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w900,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SparklinePainter extends CustomPainter {
  final List<double> values;
  final Color color;

  const _SparklinePainter({required this.values, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) return;
    final maxValue = values.reduce(math.max);
    final minValue = values.reduce(math.min);
    final path = Path();
    for (var i = 0; i < values.length; i++) {
      final x = i / (values.length - 1) * size.width;
      final y =
          size.height -
          ((values[i] - minValue) / (maxValue - minValue + 0.01) * size.height);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    final fill = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
      fill,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [color.withValues(alpha: 0.35), Colors.transparent],
        ).createShader(Offset.zero & size),
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant _SparklinePainter oldDelegate) =>
      oldDelegate.values != values || oldDelegate.color != color;
}

class _CctvPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final sky = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFF25415A), Color(0xFF5B6B67), Color(0xFF1A242C)],
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, sky);

    final treePaint = Paint()..color = const Color(0xFF224E38);
    for (var i = 0; i < 18; i++) {
      final x = i * size.width / 17;
      canvas.drawCircle(Offset(x, 46 + (i % 3) * 12), 34, treePaint);
    }

    final road = Path()
      ..moveTo(size.width * 0.35, 0)
      ..lineTo(size.width * 0.75, size.height)
      ..lineTo(size.width * 0.18, size.height)
      ..lineTo(size.width * 0.47, 0)
      ..close();
    canvas.drawPath(road, Paint()..color = const Color(0xFF32383E));

    final lanePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.72)
      ..strokeWidth = 2;
    for (final x in [0.34, 0.50, 0.66]) {
      canvas.drawLine(
        Offset(size.width * x, 28),
        Offset(size.width * (x - 0.16), size.height),
        lanePaint,
      );
    }
    canvas.drawRect(
      Rect.fromLTWH(0, size.height * 0.52, size.width, size.height * 0.48),
      Paint()..color = Colors.black.withValues(alpha: 0.10),
    );

    _drawCar(
      canvas,
      Offset(size.width * 0.55, size.height * 0.58),
      86,
      const Color(0xFF1A252D),
    );
    _drawCar(
      canvas,
      Offset(size.width * 0.54, size.height * 0.30),
      56,
      const Color(0xFFB9C2C1),
    );
    _drawBus(
      canvas,
      Offset(size.width * 0.18, size.height * 0.25),
      112,
      const Color(0xFF1D6DAB),
    );
    _drawMotor(
      canvas,
      Offset(size.width * 0.73, size.height * 0.46),
      35,
      const Color(0xFFB34B2F),
    );
  }

  void _drawCar(Canvas canvas, Offset center, double width, Color color) {
    final body = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: width, height: width * 0.62),
      const Radius.circular(8),
    );
    canvas.drawRRect(body, Paint()..color = color);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: center.translate(0, -width * 0.05),
          width: width * 0.58,
          height: width * 0.25,
        ),
        const Radius.circular(5),
      ),
      Paint()..color = const Color(0xFF6C8792),
    );
    canvas.drawCircle(
      center.translate(-width * 0.30, width * 0.28),
      5,
      Paint()..color = Colors.black87,
    );
    canvas.drawCircle(
      center.translate(width * 0.30, width * 0.28),
      5,
      Paint()..color = Colors.black87,
    );
  }

  void _drawBus(Canvas canvas, Offset center, double width, Color color) {
    final rect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: width, height: width * 0.48),
      const Radius.circular(8),
    );
    canvas.drawRRect(rect, Paint()..color = color);
    for (var i = 0; i < 4; i++) {
      canvas.drawRect(
        Rect.fromLTWH(
          center.dx - width * 0.38 + i * width * 0.18,
          center.dy - width * 0.16,
          width * 0.13,
          width * 0.13,
        ),
        Paint()..color = const Color(0xFF9BC6D8),
      );
    }
  }

  void _drawMotor(Canvas canvas, Offset center, double width, Color color) {
    canvas.drawCircle(
      center.translate(-width * 0.32, width * 0.20),
      width * 0.16,
      Paint()..color = Colors.black,
    );
    canvas.drawCircle(
      center.translate(width * 0.32, width * 0.20),
      width * 0.16,
      Paint()..color = Colors.black,
    );
    canvas.drawLine(
      center.translate(-width * 0.25, width * 0.1),
      center.translate(width * 0.2, -width * 0.2),
      Paint()
        ..color = color
        ..strokeWidth = 5,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ZonePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width * 0.12, size.height * 0.1)
      ..lineTo(size.width * 0.92, size.height * 0.25)
      ..lineTo(size.width * 0.58, size.height * 0.92)
      ..lineTo(size.width * 0.02, size.height * 0.48)
      ..close();
    canvas.drawPath(
      path,
      Paint()..color = DashboardPage._red.withValues(alpha: 0.30),
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = DashboardPage._red
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _VehicleThumbPainter extends CustomPainter {
  final int seed;
  final Color color;

  const _VehicleThumbPainter({required this.seed, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = Color.lerp(const Color(0xFF243848), color, 0.16)!,
    );
    final road = Paint()..color = const Color(0xFF333A42);
    canvas.drawRect(
      Rect.fromLTWH(0, size.height * 0.52, size.width, size.height * 0.48),
      road,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(size.width * 0.52, size.height * 0.56),
          width: 34 + seed * 2,
          height: 22,
        ),
        const Radius.circular(5),
      ),
      Paint()..color = Color.lerp(Colors.white, color, 0.3)!,
    );
    canvas.drawLine(
      Offset(4, size.height - 3),
      Offset(size.width - 4, size.height - 3),
      Paint()
        ..color = color
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant _VehicleThumbPainter oldDelegate) => false;
}

class _TrendPainter extends CustomPainter {
  final List<double> red;
  final List<double> orange;
  final List<double> green;

  const _TrendPainter({
    required this.red,
    required this.orange,
    required this.green,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final grid = Paint()
      ..color = Colors.white.withValues(alpha: 0.07)
      ..strokeWidth = 1;
    for (var i = 0; i <= 4; i++) {
      final y = i / 4 * size.height;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }
    for (var i = 0; i < 7; i++) {
      final x = i / 6 * size.width;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    _drawLine(canvas, size, red, DashboardPage._red);
    _drawLine(canvas, size, orange, DashboardPage._orange);
    _drawLine(canvas, size, green, DashboardPage._green);
  }

  void _drawLine(Canvas canvas, Size size, List<double> values, Color color) {
    final path = Path();
    for (var i = 0; i < values.length; i++) {
      final x = i / (values.length - 1) * size.width;
      final y = size.height - (values[i] / 100 * size.height);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
      canvas.drawCircle(Offset(x, y), 3, Paint()..color = color);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant _TrendPainter oldDelegate) => false;
}

class _DonutPainter extends CustomPainter {
  const _DonutPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;
    var start = -math.pi / 2;
    final parts = [
      (0.42, DashboardPage._red),
      (0.28, DashboardPage._orange),
      (0.14, DashboardPage._green),
      (0.16, DashboardPage._purple),
    ];
    for (final part in parts) {
      final sweep = part.$1 * math.pi * 2;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        start,
        sweep,
        true,
        Paint()..color = part.$2,
      );
      start += sweep;
    }
    canvas.drawCircle(
      center,
      radius * 0.55,
      Paint()..color = DashboardPage._panel,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _MapPainter extends CustomPainter {
  const _MapPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFF172536),
    );
    final rng = math.Random(2);
    final road = Paint()
      ..color = Colors.white.withValues(alpha: 0.10)
      ..strokeWidth = 1.2;
    for (var i = 0; i < 28; i++) {
      final y = rng.nextDouble() * size.height;
      canvas.drawLine(
        Offset(0, y),
        Offset(
          size.width,
          (y + rng.nextDouble() * 90 - 45).clamp(0, size.height).toDouble(),
        ),
        road,
      );
    }
    for (var i = 0; i < 18; i++) {
      final x = rng.nextDouble() * size.width;
      canvas.drawLine(
        Offset(x, 0),
        Offset(
          (x + rng.nextDouble() * 90 - 45).clamp(0, size.width).toDouble(),
          size.height,
        ),
        road,
      );
    }
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = LinearGradient(
          colors: [Colors.transparent, Colors.black.withValues(alpha: 0.38)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(Offset.zero & size),
    );
    final labels = [
      ('Jakarta', Offset(size.width * 0.56, size.height * 0.18)),
      ('KOTA TUA', Offset(size.width * 0.64, size.height * 0.12)),
      ('BLOK M', Offset(size.width * 0.50, size.height * 0.55)),
      ('PASAR MINGGU', Offset(size.width * 0.73, size.height * 0.78)),
    ];
    for (final label in labels) {
      final textPainter = TextPainter(
        text: TextSpan(
          text: label.$1,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.74),
            fontSize: label.$1 == 'Jakarta' ? 16 : 11,
            fontWeight: FontWeight.w700,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      textPainter.paint(canvas, label.$2);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
