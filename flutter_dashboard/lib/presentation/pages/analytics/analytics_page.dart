import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_dashboard/routes/app_routes.dart';

class AnalyticsPage extends StatelessWidget {
  const AnalyticsPage({super.key});

  static const bg = Color(0xFF06111D);
  static const side = Color(0xFF071525);
  static const panel = Color(0xFF0B1A2A);
  static const panel2 = Color(0xFF0E2235);
  static const line = Color(0xFF1E3348);
  static const muted = Color(0xFF9AA8B8);
  static const blue = Color(0xFF2AA8FF);
  static const red = Color(0xFFFF4D4F);
  static const orange = Color(0xFFFFA31A);
  static const green = Color(0xFF45E586);
  static const purple = Color(0xFF8B5CFF);

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 1180;

    return Scaffold(
      backgroundColor: AnalyticsPage.bg,
      body: Row(
        children: [
          if (!compact) const _AnalyticsSidebar(),
          Expanded(
            child: Column(
              children: [
                _TopBar(compact: compact),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: compact ? const _CompactAnalytics() : const _WideAnalytics(),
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

class _WideAnalytics extends StatelessWidget {
  const _WideAnalytics();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        _FilterRow(),
        SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _KpiCard(title: 'TOTAL VIOLATIONS', value: '1.248', sub: '+18.2%\nvs 08 Mei - 14 Mei 2026', icon: Icons.assignment_outlined, color: AnalyticsPage.purple, spark: [18, 28, 25, 42, 30, 55, 36])),
            SizedBox(width: 12),
            Expanded(child: _KpiCard(title: 'ILLEGAL PARKING', value: '563', sub: '+22.5%\nvs 08 Mei - 14 Mei 2026', icon: Icons.local_parking, color: AnalyticsPage.red, spark: [14, 20, 18, 31, 23, 46, 28])),
            SizedBox(width: 12),
            Expanded(child: _KpiCard(title: 'BUS LANE VIOLATION', value: '352', sub: '+15.7%\nvs 08 Mei - 14 Mei 2026', icon: Icons.directions_bus, color: AnalyticsPage.orange, spark: [12, 19, 22, 31, 24, 43, 28])),
            SizedBox(width: 12),
            Expanded(child: _KpiCard(title: 'BICYCLE LANE VIOLATION', value: '187', sub: '-5.2%\nvs 08 Mei - 14 Mei 2026', icon: Icons.pedal_bike, color: AnalyticsPage.green, spark: [6, 11, 10, 22, 14, 31, 18])),
            SizedBox(width: 12),
            Expanded(child: _KpiCard(title: 'LONG STOP VIOLATION', value: '146', sub: '+11.3%\nvs 08 Mei - 14 Mei 2026', icon: Icons.schedule, color: AnalyticsPage.blue, spark: [8, 13, 10, 20, 12, 26, 16])),
          ],
        ),
        SizedBox(height: 14),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 5, child: _DailyTrendPanel()),
            SizedBox(width: 12),
            Expanded(flex: 5, child: _HourlyPanel()),
            SizedBox(width: 12),
            Expanded(flex: 5, child: _ViolationTypePanel()),
          ],
        ),
        SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 5, child: _LocationPanel()),
            SizedBox(width: 12),
            Expanded(flex: 5, child: _VehicleDistributionPanel()),
            SizedBox(width: 12),
            Expanded(flex: 5, child: _DayOfWeekPanel()),
          ],
        ),
        SizedBox(height: 12),
        _InsightsPanel(),
      ],
    );
  }
}

class _CompactAnalytics extends StatelessWidget {
  const _CompactAnalytics();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        _FilterRow(),
        SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            SizedBox(width: 260, child: _KpiCard(title: 'TOTAL VIOLATIONS', value: '1.248', sub: '+18.2%\nvs 08 Mei - 14 Mei 2026', icon: Icons.assignment_outlined, color: AnalyticsPage.purple, spark: [18, 28, 25, 42, 30, 55, 36])),
            SizedBox(width: 260, child: _KpiCard(title: 'ILLEGAL PARKING', value: '563', sub: '+22.5%\nvs 08 Mei - 14 Mei 2026', icon: Icons.local_parking, color: AnalyticsPage.red, spark: [14, 20, 18, 31, 23, 46, 28])),
            SizedBox(width: 260, child: _KpiCard(title: 'BUS LANE VIOLATION', value: '352', sub: '+15.7%\nvs 08 Mei - 14 Mei 2026', icon: Icons.directions_bus, color: AnalyticsPage.orange, spark: [12, 19, 22, 31, 24, 43, 28])),
            SizedBox(width: 260, child: _KpiCard(title: 'BICYCLE LANE VIOLATION', value: '187', sub: '-5.2%\nvs 08 Mei - 14 Mei 2026', icon: Icons.pedal_bike, color: AnalyticsPage.green, spark: [6, 11, 10, 22, 14, 31, 18])),
            SizedBox(width: 260, child: _KpiCard(title: 'LONG STOP VIOLATION', value: '146', sub: '+11.3%\nvs 08 Mei - 14 Mei 2026', icon: Icons.schedule, color: AnalyticsPage.blue, spark: [8, 13, 10, 20, 12, 26, 16])),
          ],
        ),
        SizedBox(height: 14),
        _DailyTrendPanel(),
        SizedBox(height: 12),
        _HourlyPanel(),
        SizedBox(height: 12),
        _ViolationTypePanel(),
        SizedBox(height: 12),
        _LocationPanel(),
        SizedBox(height: 12),
        _VehicleDistributionPanel(),
        SizedBox(height: 12),
        _DayOfWeekPanel(),
        SizedBox(height: 12),
        _InsightsPanel(),
      ],
    );
  }
}

class _AnalyticsSidebar extends StatelessWidget {
  const _AnalyticsSidebar();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 218,
      decoration: const BoxDecoration(
        color: AnalyticsPage.side,
        border: Border(right: BorderSide(color: AnalyticsPage.line)),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 24, 16, 28),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(colors: [Color(0xFF22C5FF), Color(0xFF345DFF)]),
                  ),
                  child: const Icon(Icons.visibility, color: Colors.black87),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('SmartVision', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
                      Text('Traffic AI', style: TextStyle(color: AnalyticsPage.blue, fontSize: 13, fontWeight: FontWeight.w800)),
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
                _SideItem(icon: Icons.home_rounded, label: 'Dashboard', route: AppRoutes.dashboard),
                _SideItem(icon: Icons.videocam_outlined, label: 'Live Monitoring', route: AppRoutes.liveMonitoring),
                _SideItem(icon: Icons.assignment_outlined, label: 'Violations', route: AppRoutes.violations),
                _SideItem(icon: Icons.location_on_outlined, label: 'Heatmap', route: AppRoutes.heatmap),
                _SideItem(icon: Icons.bar_chart_outlined, label: 'Analytics', route: AppRoutes.analytics, active: true),
                _SideItem(icon: Icons.lightbulb_outline, label: 'Recommendations', route: AppRoutes.recommendations),
                _SideItem(icon: Icons.description_outlined, label: 'Executive Summary', route: AppRoutes.executiveSummary),
                SizedBox(height: 20),
                Divider(color: AnalyticsPage.line),
                Padding(
                  padding: EdgeInsets.fromLTRB(12, 12, 0, 14),
                  child: Text('MANAGEMENT', style: TextStyle(color: AnalyticsPage.muted, fontSize: 11, fontWeight: FontWeight.w800)),
                ),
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
              border: Border.all(color: AnalyticsPage.line),
            ),
            child: const Row(
              children: [
                Icon(Icons.shield_outlined, color: AnalyticsPage.blue, size: 34),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('DISHUB', style: TextStyle(fontWeight: FontWeight.w900)),
                      Text('DKI JAKARTA', style: TextStyle(fontWeight: FontWeight.w700)),
                      Text('Smart City Initiative', style: TextStyle(color: AnalyticsPage.muted, fontSize: 11)),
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

  const _SideItem({required this.icon, required this.label, this.route, this.active = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        gradient: active ? const LinearGradient(colors: [Color(0xFF365DFF), Color(0xFF294BFF)]) : null,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        dense: true,
        minLeadingWidth: 24,
        leading: Icon(icon, color: active ? Colors.white : AnalyticsPage.muted, size: 20),
        title: Text(label, style: TextStyle(color: active ? Colors.white : Colors.white.withValues(alpha: 0.76), fontSize: 14)),
        onTap: route == null ? null : () => Navigator.of(context).pushReplacementNamed(route!),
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
      height: 80,
      padding: EdgeInsets.symmetric(horizontal: compact ? 16 : 28),
      decoration: const BoxDecoration(
        color: AnalyticsPage.bg,
        border: Border(bottom: BorderSide(color: AnalyticsPage.line)),
      ),
      child: Row(
        children: [
          const Icon(Icons.menu, color: Colors.white70),
          const SizedBox(width: 30),
          const Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Analytics', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
                SizedBox(height: 6),
                Row(
                  children: [
                    Text('Dashboard', style: TextStyle(color: Colors.white70, fontSize: 13)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Icon(Icons.chevron_right, color: AnalyticsPage.muted, size: 15),
                    ),
                    Text('Analytics', style: TextStyle(color: Colors.white70, fontSize: 13)),
                  ],
                ),
              ],
            ),
          ),
          if (!compact) ...[
            const _TopFilter(label: '5 Mei 2026 - 21 Mei 2026', icon: Icons.event),
            const SizedBox(width: 14),
            const _TopFilter(label: 'Compare', icon: Icons.radio_button_checked),
            const SizedBox(width: 18),
            Container(width: 1, height: 34, color: AnalyticsPage.line),
            const SizedBox(width: 18),
            const Icon(Icons.calendar_today_outlined, color: Colors.white70, size: 20),
            const SizedBox(width: 14),
            const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('21 Mei 2026', style: TextStyle(fontSize: 12)),
                Text('Kamis', style: TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
            const SizedBox(width: 26),
            Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.notifications_none, size: 24),
                Positioned(
                  right: -7,
                  top: -8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                    decoration: BoxDecoration(color: AnalyticsPage.red, borderRadius: BorderRadius.circular(8)),
                    child: const Text('12', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900)),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 26),
            const CircleAvatar(radius: 16, backgroundColor: Colors.white70, child: Icon(Icons.person, color: Colors.black54, size: 17)),
            const SizedBox(width: 10),
            const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Admin Dishub', style: TextStyle(fontWeight: FontWeight.w900)),
                Text('Administrator', style: TextStyle(color: AnalyticsPage.muted, fontSize: 12)),
              ],
            ),
            const SizedBox(width: 18),
            const Icon(Icons.keyboard_arrow_down, color: Colors.white70),
          ],
        ],
      ),
    );
  }
}

class _FilterRow extends StatelessWidget {
  const _FilterRow();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: const [
          SizedBox(width: 238, child: _LabeledSelect(label: 'Date Range', value: '15 Mei 2026 - 21 Mei 2026', icon: Icons.event)),
          SizedBox(width: 14),
          SizedBox(width: 178, child: _LabeledSelect(label: 'Violation Type', value: 'All Types', icon: Icons.keyboard_arrow_down)),
          SizedBox(width: 14),
          SizedBox(width: 178, child: _LabeledSelect(label: 'Location', value: 'All Locations', icon: Icons.keyboard_arrow_down)),
          SizedBox(width: 14),
          SizedBox(width: 178, child: _LabeledSelect(label: 'Camera', value: 'All Cameras', icon: Icons.keyboard_arrow_down)),
          SizedBox(width: 24),
          _ResetFilterButton(),
          SizedBox(width: 24),
          _ExportButton(),
        ],
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String title;
  final String value;
  final String sub;
  final IconData icon;
  final Color color;
  final List<double> spark;

  const _KpiCard({required this.title, required this.value, required this.sub, required this.icon, required this.color, required this.spark});

  @override
  Widget build(BuildContext context) {
    final isDown = sub.startsWith('-');
    return _Panel(
      height: 126,
      gradientColor: color,
      child: Stack(
        children: [
          Positioned(right: 0, top: -2, child: CircleAvatar(radius: 25, backgroundColor: color.withValues(alpha: 0.18), child: Icon(icon, color: color, size: 30))),
          Positioned(right: 10, bottom: 8, width: 78, height: 38, child: CustomPaint(painter: _SparkPainter(values: spark, color: color))),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w900)),
              const SizedBox(height: 12),
              Text(value, style: TextStyle(color: color, fontSize: 30, fontWeight: FontWeight.w900, height: 0.9)),
              const SizedBox(height: 9),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: isDown ? '↓ ' : '↑ ', style: TextStyle(color: isDown ? AnalyticsPage.red : AnalyticsPage.green, fontWeight: FontWeight.w900)),
                    TextSpan(text: sub, style: TextStyle(color: isDown ? AnalyticsPage.red : AnalyticsPage.green, fontSize: 12, height: 1.35)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DailyTrendPanel extends StatelessWidget {
  const _DailyTrendPanel();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 268,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Violations Trend (Daily)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
          const SizedBox(height: 14),
          const Row(
            children: [
              _Legend(color: AnalyticsPage.red, label: 'Illegal Parking'),
              SizedBox(width: 18),
              _Legend(color: AnalyticsPage.orange, label: 'Bus Lane'),
              SizedBox(width: 18),
              _Legend(color: AnalyticsPage.green, label: 'Bicycle Lane'),
              SizedBox(width: 18),
              _Legend(color: AnalyticsPage.blue, label: 'Long Stop'),
            ],
          ),
          const SizedBox(height: 10),
          Expanded(child: CustomPaint(painter: _MultiLineChartPainter(), child: Container())),
        ],
      ),
    );
  }
}

class _HourlyPanel extends StatelessWidget {
  const _HourlyPanel();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 268,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Violations by Hour (Average)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
          const SizedBox(height: 12),
          Expanded(child: CustomPaint(painter: _HourlyChartPainter(), child: Container())),
        ],
      ),
    );
  }
}

class _ViolationTypePanel extends StatelessWidget {
  const _ViolationTypePanel();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 268,
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Violations by Type', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
                Spacer(),
                SizedBox(height: 156, child: CustomPaint(painter: _DonutPainter(parts: [(0.451, AnalyticsPage.red), (0.282, AnalyticsPage.orange), (0.150, AnalyticsPage.green), (0.117, AnalyticsPage.blue)]))),
                Spacer(),
              ],
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                _TableLegendHeader(headers: ['Type', 'Total', 'Percentage']),
                _TypeRow(color: AnalyticsPage.red, label: 'Illegal Parking', total: '563', percent: '45.1%'),
                _TypeRow(color: AnalyticsPage.orange, label: 'Bus Lane Violation', total: '352', percent: '28.2%'),
                _TypeRow(color: AnalyticsPage.green, label: 'Bicycle Lane Violation', total: '187', percent: '15.0%'),
                _TypeRow(color: AnalyticsPage.blue, label: 'Long Stop Violation', total: '146', percent: '11.7%'),
                Divider(color: AnalyticsPage.line),
                _TypeRow(color: Colors.transparent, label: 'Total', total: '1.248', percent: '100%', bold: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LocationPanel extends StatelessWidget {
  const _LocationPanel();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 288,
      child: Column(
        children: [
          const _PanelTitleRow(title: 'Violations by Location (Top 10)', action: 'View on Map', icon: Icons.location_on_outlined),
          const SizedBox(height: 14),
          Expanded(child: CustomPaint(painter: _HorizontalBarPainter(), child: Container())),
        ],
      ),
    );
  }
}

class _VehicleDistributionPanel extends StatelessWidget {
  const _VehicleDistributionPanel();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 288,
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Vehicle Type Distribution', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
                Spacer(),
                SizedBox(height: 160, child: CustomPaint(painter: _DonutPainter(parts: [(0.587, AnalyticsPage.blue), (0.330, AnalyticsPage.green), (0.054, AnalyticsPage.orange), (0.029, AnalyticsPage.red)]))),
                Spacer(),
              ],
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                _TableLegendHeader(headers: ['Vehicle Type', 'Total', 'Percentage']),
                _TypeRow(color: AnalyticsPage.blue, label: 'Motorcycle', total: '732', percent: '58.7%'),
                _TypeRow(color: AnalyticsPage.green, label: 'Car', total: '412', percent: '33.0%'),
                _TypeRow(color: AnalyticsPage.orange, label: 'Bus', total: '68', percent: '5.4%'),
                _TypeRow(color: AnalyticsPage.red, label: 'Truck', total: '36', percent: '2.9%'),
                Divider(color: AnalyticsPage.line),
                _TypeRow(color: Colors.transparent, label: 'Total', total: '1.248', percent: '100%', bold: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DayOfWeekPanel extends StatelessWidget {
  const _DayOfWeekPanel();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 288,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Violations by Day of Week (Total)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
          const SizedBox(height: 12),
          Expanded(child: CustomPaint(painter: _VerticalBarPainter(), child: Container())),
        ],
      ),
    );
  }
}

class _InsightsPanel extends StatelessWidget {
  const _InsightsPanel();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 138,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Key Insights', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
          const SizedBox(height: 14),
          Expanded(
            child: Row(
              children: const [
                Expanded(child: _InsightCard(icon: Icons.trending_up, color: AnalyticsPage.red, text: 'Illegal parking violations meningkat 22.5% dibanding periode sebelumnya.')),
                SizedBox(width: 12),
                Expanded(child: _InsightCard(icon: Icons.schedule, color: AnalyticsPage.orange, text: 'Pelanggaran tertinggi terjadi pada jam 17:00 - 19:00 dengan rata-rata 112 kejadian.')),
                SizedBox(width: 12),
                Expanded(child: _InsightCard(icon: Icons.location_on, color: AnalyticsPage.green, text: 'Lokasi Pasar Minggu merupakan hotspot tertinggi dengan 158 pelanggaran.')),
                SizedBox(width: 12),
                Expanded(child: _InsightCard(icon: Icons.pedal_bike, color: AnalyticsPage.blue, text: 'Motorcycle merupakan jenis kendaraan paling banyak terlibat pelanggaran (58.7%).')),
                SizedBox(width: 12),
                Expanded(child: _InsightCard(icon: Icons.description_outlined, color: AnalyticsPage.purple, text: 'Tren pelanggaran meningkat pada pertengahan minggu dan akhir pekan.')),
              ],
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
  final Color? gradientColor;

  const _Panel({required this.child, this.height, this.gradientColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AnalyticsPage.line),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AnalyticsPage.panel2,
            AnalyticsPage.panel,
            if (gradientColor != null) gradientColor!.withValues(alpha: 0.13) else AnalyticsPage.panel,
          ],
        ),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.18), blurRadius: 18, offset: const Offset(0, 10)),
        ],
      ),
      child: child,
    );
  }
}

class _TopFilter extends StatelessWidget {
  final String label;
  final IconData icon;

  const _TopFilter({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.04), borderRadius: BorderRadius.circular(6), border: Border.all(color: AnalyticsPage.line)),
      child: Row(
        children: [
          Icon(icon, size: 16),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _LabeledSelect extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _LabeledSelect({required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: AnalyticsPage.muted, fontSize: 12)),
        const SizedBox(height: 5),
        Container(
          height: 34,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.04), borderRadius: BorderRadius.circular(6), border: Border.all(color: AnalyticsPage.line)),
          child: Row(
            children: [
              Expanded(child: Text(value, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13))),
              Icon(icon, color: Colors.white70, size: 16),
            ],
          ),
        ),
      ],
    );
  }
}

class _ResetFilterButton extends StatelessWidget {
  const _ResetFilterButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(color: AnalyticsPage.blue.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(6), border: Border.all(color: AnalyticsPage.blue.withValues(alpha: 0.45))),
      child: const Center(child: Text('Reset Filter', style: TextStyle(color: AnalyticsPage.blue, fontWeight: FontWeight.w900))),
    );
  }
}

class _ExportButton extends StatelessWidget {
  const _ExportButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(color: AnalyticsPage.purple.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(6), border: Border.all(color: AnalyticsPage.purple.withValues(alpha: 0.55))),
      child: const Row(
        children: [
          Icon(Icons.download_outlined, color: AnalyticsPage.purple, size: 17),
          SizedBox(width: 8),
          Text('Export Report', style: TextStyle(color: AnalyticsPage.purple, fontWeight: FontWeight.w900)),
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
        Container(width: 14, height: 5, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8))),
        const SizedBox(width: 7),
        Text(label, style: const TextStyle(fontSize: 11)),
      ],
    );
  }
}

class _PanelTitleRow extends StatelessWidget {
  final String title;
  final String? action;
  final IconData? icon;

  const _PanelTitleRow({required this.title, this.action, this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900))),
        if (icon != null) Icon(icon, color: AnalyticsPage.blue, size: 16),
        if (action != null) ...[
          const SizedBox(width: 6),
          Text(action!, style: const TextStyle(color: AnalyticsPage.blue, fontSize: 12)),
        ],
      ],
    );
  }
}

class _TableLegendHeader extends StatelessWidget {
  final List<String> headers;

  const _TableLegendHeader({required this.headers});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(flex: 3, child: Text(headers[0], style: const TextStyle(color: AnalyticsPage.muted, fontSize: 11))),
          Expanded(child: Text(headers[1], textAlign: TextAlign.right, style: const TextStyle(color: AnalyticsPage.muted, fontSize: 11))),
          Expanded(child: Text(headers[2], textAlign: TextAlign.right, style: const TextStyle(color: AnalyticsPage.muted, fontSize: 11))),
        ],
      ),
    );
  }
}

class _TypeRow extends StatelessWidget {
  final Color color;
  final String label;
  final String total;
  final String percent;
  final bool bold;

  const _TypeRow({required this.color, required this.label, required this.total, required this.percent, this.bold = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          if (color != Colors.transparent) Container(width: 11, height: 11, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))) else const SizedBox(width: 11),
          const SizedBox(width: 8),
          Expanded(flex: 3, child: Text(label, style: TextStyle(fontSize: 12, fontWeight: bold ? FontWeight.w900 : FontWeight.w500))),
          Expanded(child: Text(total, textAlign: TextAlign.right, style: TextStyle(fontSize: 12, fontWeight: bold ? FontWeight.w900 : FontWeight.w700))),
          Expanded(child: Text(percent, textAlign: TextAlign.right, style: TextStyle(fontSize: 12, fontWeight: bold ? FontWeight.w900 : FontWeight.w700))),
        ],
      ),
    );
  }
}

class _InsightCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String text;

  const _InsightCard({required this.icon, required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.04), borderRadius: BorderRadius.circular(8), border: Border.all(color: AnalyticsPage.line)),
      child: Row(
        children: [
          CircleAvatar(radius: 22, backgroundColor: color.withValues(alpha: 0.16), child: Icon(icon, color: color)),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 12, height: 1.35))),
        ],
      ),
    );
  }
}

class _SparkPainter extends CustomPainter {
  final List<double> values;
  final Color color;

  const _SparkPainter({required this.values, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final maxValue = values.reduce(math.max);
    final minValue = values.reduce(math.min);
    final path = Path();
    for (var i = 0; i < values.length; i++) {
      final x = i / (values.length - 1) * size.width;
      final y = size.height - ((values[i] - minValue) / (maxValue - minValue + 0.01) * size.height);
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
    canvas.drawPath(fill, Paint()..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [color.withValues(alpha: 0.35), Colors.transparent]).createShader(Offset.zero & size));
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    );
  }

  @override
  bool shouldRepaint(covariant _SparkPainter oldDelegate) => false;
}

class _MultiLineChartPainter extends CustomPainter {
  const _MultiLineChartPainter();

  @override
  void paint(Canvas canvas, Size size) {
    _drawGrid(canvas, size, 4, 7);
    _drawLine(canvas, size, [196, 190, 224, 228, 184, 178, 198], 300, AnalyticsPage.red);
    _drawLine(canvas, size, [140, 138, 168, 168, 132, 116, 148], 300, AnalyticsPage.orange);
    _drawLine(canvas, size, [42, 40, 64, 70, 44, 42, 58], 300, AnalyticsPage.green);
    _drawLine(canvas, size, [17, 16, 24, 26, 18, 15, 19], 300, AnalyticsPage.blue);

    final tooltip = RRect.fromRectAndRadius(Rect.fromLTWH(size.width * 0.66, size.height * 0.12, 138, 92), const Radius.circular(6));
    canvas.drawRRect(tooltip, Paint()..color = const Color(0xE60A1420));
    final tp = TextPainter(
      text: const TextSpan(text: '18 Mei 2026\n● Illegal Parking: 98\n● Bus Lane: 67\n● Bicycle Lane: 28\n● Long Stop: 21', style: TextStyle(color: Colors.white, fontSize: 10, height: 1.45)),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, Offset(size.width * 0.68, size.height * 0.15));
  }

  void _drawGrid(Canvas canvas, Size size, int rows, int cols) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.08)
      ..strokeWidth = 1;
    for (var i = 0; i <= rows; i++) {
      final y = i / rows * size.height;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
    for (var i = 0; i <= cols; i++) {
      final x = i / cols * size.width;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
  }

  void _drawLine(Canvas canvas, Size size, List<double> values, double maxValue, Color color) {
    final path = Path();
    for (var i = 0; i < values.length; i++) {
      final x = i / (values.length - 1) * size.width;
      final y = size.height - values[i] / maxValue * size.height;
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
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _HourlyChartPainter extends CustomPainter {
  const _HourlyChartPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final grid = Paint()
      ..color = Colors.white.withValues(alpha: 0.08)
      ..strokeWidth = 1;
    for (var i = 0; i <= 4; i++) {
      final y = i / 4 * size.height;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }
    final values = [25, 14, 13, 16, 24, 28, 40, 58, 48, 50, 64, 55, 62, 58, 82, 88, 78, 112, 94, 80, 84, 62, 38, 30];
    final path = Path();
    for (var i = 0; i < values.length; i++) {
      final x = i / (values.length - 1) * size.width;
      final y = size.height - values[i] / 150 * size.height;
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
      canvas.drawCircle(Offset(x, y), 2.5, Paint()..color = AnalyticsPage.purple);
    }
    final fill = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(fill, Paint()..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [AnalyticsPage.purple.withValues(alpha: 0.45), Colors.transparent]).createShader(Offset.zero & size));
    canvas.drawPath(
      path,
      Paint()
        ..color = AnalyticsPage.purple
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    final labelRect = RRect.fromRectAndRadius(Rect.fromLTWH(size.width * 0.62, 0, 112, 48), const Radius.circular(5));
    canvas.drawRRect(labelRect, Paint()..color = const Color(0xE60A1420));
    final label = TextPainter(text: const TextSpan(text: '18:00\nAvg Violations: 112', style: TextStyle(color: Colors.white, fontSize: 11, height: 1.35)), textDirection: TextDirection.ltr)..layout();
    label.paint(canvas, Offset(size.width * 0.64, 8));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _DonutPainter extends CustomPainter {
  final List<(double, Color)> parts;

  const _DonutPainter({required this.parts});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;
    var start = -math.pi / 2;
    for (final part in parts) {
      final sweep = part.$1 * math.pi * 2;
      canvas.drawArc(Rect.fromCircle(center: center, radius: radius), start, sweep, true, Paint()..color = part.$2);
      start += sweep;
    }
    canvas.drawCircle(center, radius * 0.56, Paint()..color = AnalyticsPage.panel);
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) => false;
}

class _HorizontalBarPainter extends CustomPainter {
  const _HorizontalBarPainter();

  @override
  void paint(Canvas canvas, Size size) {
    const rows = [
      ('Pasar Minggu', 158.0, AnalyticsPage.red),
      ('Dukuh Atas', 132.0, AnalyticsPage.orange),
      ('Blok M', 94.0, AnalyticsPage.orange),
      ('Tanah Abang', 118.0, AnalyticsPage.green),
      ('Kota Tua', 78.0, AnalyticsPage.blue),
      ('Monas', 64.0, AnalyticsPage.purple),
      ('Cawang', 56.0, AnalyticsPage.blue),
      ('Menteng', 44.0, AnalyticsPage.red),
      ('Jatinegara', 38.0, AnalyticsPage.green),
      ('Kelapa Gading', 31.0, AnalyticsPage.blue),
    ];
    final labelWidth = 86.0;
    final barWidth = size.width - labelWidth - 48;
    for (var i = 0; i < rows.length; i++) {
      final y = i * size.height / rows.length + 3;
      final row = rows[i];
      _paintText(canvas, row.$1, Offset(0, y + 2), 11, Colors.white);
      final width = row.$2 / 200 * barWidth;
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(labelWidth, y, width, 10), const Radius.circular(4)), Paint()..color = row.$3);
      _paintText(canvas, row.$2.toInt().toString(), Offset(labelWidth + width + 8, y - 2), 11, Colors.white);
    }
    _paintText(canvas, 'Total Violations', Offset(size.width * 0.48, size.height - 10), 11, Colors.white70);
  }

  void _paintText(Canvas canvas, String text, Offset offset, double size, Color color) {
    final tp = TextPainter(text: TextSpan(text: text, style: TextStyle(color: color, fontSize: size)), textDirection: TextDirection.ltr)..layout();
    tp.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _VerticalBarPainter extends CustomPainter {
  const _VerticalBarPainter();

  @override
  void paint(Canvas canvas, Size size) {
    const labels = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'];
    const values = [162, 174, 198, 207, 192, 165, 150];
    final grid = Paint()
      ..color = Colors.white.withValues(alpha: 0.08)
      ..strokeWidth = 1;
    for (var i = 0; i <= 4; i++) {
      final y = i / 4 * (size.height - 28);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }
    final slot = size.width / labels.length;
    for (var i = 0; i < labels.length; i++) {
      final barHeight = values[i] / 250 * (size.height - 44);
      final x = i * slot + slot * 0.24;
      final y = size.height - 28 - barHeight;
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(x, y, slot * 0.52, barHeight), const Radius.circular(4)), Paint()..shader = const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [AnalyticsPage.purple, Color(0xFF2E236F)]).createShader(Rect.fromLTWH(x, y, slot * 0.52, barHeight)));
      _paintText(canvas, values[i].toString(), Offset(x + 2, y - 18), 12, Colors.white);
      _paintText(canvas, labels[i], Offset(i * slot + 3, size.height - 18), 11, Colors.white70);
    }
  }

  void _paintText(Canvas canvas, String text, Offset offset, double size, Color color) {
    final tp = TextPainter(text: TextSpan(text: text, style: TextStyle(color: color, fontSize: size, fontWeight: FontWeight.w800)), textDirection: TextDirection.ltr)..layout();
    tp.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
