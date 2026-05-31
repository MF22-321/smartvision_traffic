import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_dashboard/routes/app_routes.dart';

class RecommendationPage extends StatelessWidget {
  const RecommendationPage({super.key});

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
      backgroundColor: RecommendationPage.bg,
      body: Row(
        children: [
          if (!compact) const _RecommendationSidebar(),
          Expanded(
            child: Column(
              children: [
                _TopBar(compact: compact),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: compact ? const _CompactRecommendation() : const _WideRecommendation(),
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

class _WideRecommendation extends StatelessWidget {
  const _WideRecommendation();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Row(
          children: [
            Expanded(child: _KpiCard(title: 'TOTAL HOTSPOT', value: '18', sub: 'vs periode sebelumnya  ↑ 12.5%', icon: Icons.location_on, color: RecommendationPage.blue)),
            SizedBox(width: 12),
            Expanded(child: _KpiCard(title: 'HIGH RISK LOCATIONS', value: '7', sub: 'vs periode sebelumnya  ↑ 16.7%', icon: Icons.warning_amber_rounded, color: RecommendationPage.red)),
            SizedBox(width: 12),
            Expanded(child: _KpiCard(title: 'RECOMMENDED ACTIONS', value: '12', sub: 'vs periode sebelumnya  ↑ 20.0%', icon: Icons.videocam, color: RecommendationPage.orange)),
            SizedBox(width: 12),
            Expanded(child: _KpiCard(title: 'EXPECTED REDUCTION', value: '32.4%', sub: 'Jika rekomendasi dijalankan', icon: Icons.trending_down, color: RecommendationPage.green)),
          ],
        ),
        SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 6, child: _LeftColumn()),
            SizedBox(width: 12),
            Expanded(flex: 4, child: _RightColumn()),
          ],
        ),
      ],
    );
  }
}

class _CompactRecommendation extends StatelessWidget {
  const _CompactRecommendation();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            SizedBox(width: 270, child: _KpiCard(title: 'TOTAL HOTSPOT', value: '18', sub: 'vs periode sebelumnya  ↑ 12.5%', icon: Icons.location_on, color: RecommendationPage.blue)),
            SizedBox(width: 270, child: _KpiCard(title: 'HIGH RISK LOCATIONS', value: '7', sub: 'vs periode sebelumnya  ↑ 16.7%', icon: Icons.warning_amber_rounded, color: RecommendationPage.red)),
            SizedBox(width: 270, child: _KpiCard(title: 'RECOMMENDED ACTIONS', value: '12', sub: 'vs periode sebelumnya  ↑ 20.0%', icon: Icons.videocam, color: RecommendationPage.orange)),
            SizedBox(width: 270, child: _KpiCard(title: 'EXPECTED REDUCTION', value: '32.4%', sub: 'Jika rekomendasi dijalankan', icon: Icons.trending_down, color: RecommendationPage.green)),
          ],
        ),
        SizedBox(height: 12),
        _LeftColumn(),
        SizedBox(height: 12),
        _RightColumn(),
      ],
    );
  }
}

class _LeftColumn extends StatelessWidget {
  const _LeftColumn();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final stacked = constraints.maxWidth < 760;

        return Column(
          children: [
            const _HotspotMapPanel(),
            const SizedBox(height: 12),
            if (stacked) ...const [
              _RecommendationTypePanel(),
              SizedBox(height: 12),
              _SimulationImpactPanel(),
            ] else ...const [
              Row(
                children: [
                  Expanded(flex: 4, child: _RecommendationTypePanel()),
                  SizedBox(width: 12),
                  Expanded(flex: 6, child: _SimulationImpactPanel()),
                ],
              ),
            ],
          ],
        );
      },
    );
  }
}

class _RightColumn extends StatelessWidget {
  const _RightColumn();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        _TopRecommendationPanel(),
        SizedBox(height: 12),
        _RecommendationDetailPanel(),
        SizedBox(height: 12),
        _TimelinePanel(),
      ],
    );
  }
}

class _RecommendationSidebar extends StatelessWidget {
  const _RecommendationSidebar();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 218,
      decoration: const BoxDecoration(
        color: RecommendationPage.side,
        border: Border(right: BorderSide(color: RecommendationPage.line)),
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
                      Text('Traffic AI', style: TextStyle(color: RecommendationPage.blue, fontSize: 13, fontWeight: FontWeight.w800)),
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
                _SideItem(icon: Icons.bar_chart_outlined, label: 'Analytics', route: AppRoutes.analytics),
                _SideItem(icon: Icons.lightbulb_outline, label: 'Recommendations', route: AppRoutes.recommendations, active: true),
                _SideItem(icon: Icons.description_outlined, label: 'Executive Summary', route: AppRoutes.executiveSummary),
                SizedBox(height: 20),
                Divider(color: RecommendationPage.line),
                Padding(
                  padding: EdgeInsets.fromLTRB(12, 12, 0, 14),
                  child: Text('MANAGEMENT', style: TextStyle(color: RecommendationPage.muted, fontSize: 11, fontWeight: FontWeight.w800)),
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
              border: Border.all(color: RecommendationPage.line),
            ),
            child: const Row(
              children: [
                Icon(Icons.shield_outlined, color: RecommendationPage.blue, size: 34),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('DISHUB', style: TextStyle(fontWeight: FontWeight.w900)),
                      Text('DKI JAKARTA', style: TextStyle(fontWeight: FontWeight.w700)),
                      Text('Smart City Initiative', style: TextStyle(color: RecommendationPage.muted, fontSize: 11)),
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
        leading: Icon(icon, color: active ? Colors.white : RecommendationPage.muted, size: 20),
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
      padding: EdgeInsets.symmetric(horizontal: compact ? 16 : 24),
      decoration: const BoxDecoration(
        color: RecommendationPage.bg,
        border: Border(bottom: BorderSide(color: RecommendationPage.line)),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Recommendation Simulator', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
                SizedBox(height: 6),
                Row(
                  children: [
                    Text('Dashboard', style: TextStyle(color: Colors.white70, fontSize: 13)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Icon(Icons.chevron_right, color: RecommendationPage.muted, size: 15),
                    ),
                    Text('Recommendations', style: TextStyle(color: Colors.white70, fontSize: 13)),
                  ],
                ),
              ],
            ),
          ),
          if (!compact) ...[
            const _DateButton(),
            const SizedBox(width: 34),
            Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.notifications_none, size: 24),
                Positioned(
                  right: -7,
                  top: -8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                    decoration: BoxDecoration(color: RecommendationPage.red, borderRadius: BorderRadius.circular(8)),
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
                Text('Administrator', style: TextStyle(color: RecommendationPage.muted, fontSize: 12)),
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

class _KpiCard extends StatelessWidget {
  final String title;
  final String value;
  final String sub;
  final IconData icon;
  final Color color;

  const _KpiCard({required this.title, required this.value, required this.sub, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 106,
      gradientColor: color,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(title, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w900)),
                const SizedBox(height: 10),
                Text(value, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w900, height: 0.9)),
                const SizedBox(height: 10),
                Text(sub, style: TextStyle(color: sub.contains('↑') ? RecommendationPage.green : Colors.white70, fontSize: 12)),
              ],
            ),
          ),
          CircleAvatar(radius: 28, backgroundColor: color.withValues(alpha: 0.18), child: Icon(icon, color: color, size: 30)),
        ],
      ),
    );
  }
}

class _HotspotMapPanel extends StatelessWidget {
  const _HotspotMapPanel();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 500,
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 10, 8),
            child: Row(
              children: const [
                Expanded(child: Text('Violation Hotspot Map', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900))),
                SizedBox(width: 230, child: _MiniSelect(label: 'All Violation Types')),
              ],
            ),
          ),
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: const [
                CustomPaint(painter: _DarkMapPainter()),
                CustomPaint(painter: _HotspotHeatPainter()),
                Positioned(left: 18, top: 12, child: _RiskLegend()),
                Positioned(right: 16, top: 12, child: _MapLayerPanel()),
                Positioned(right: 24, bottom: 36, child: _ZoomControls()),
                Positioned(left: 210, top: 122, child: _NumberPin(number: '4', color: RecommendationPage.orange)),
                Positioned(left: 336, top: 248, child: _NumberPin(number: '3', color: RecommendationPage.red)),
                Positioned(left: 520, top: 130, child: _NumberPin(number: '2', color: RecommendationPage.red)),
                Positioned(left: 528, bottom: 92, child: _NumberPin(number: '1', color: RecommendationPage.red)),
                Positioned(left: 468, top: 62, child: _NumberPin(number: '5', color: RecommendationPage.orange)),
                Positioned(right: 254, bottom: 158, child: _NumberPin(number: '6', color: RecommendationPage.orange)),
                Positioned(right: 208, top: 128, child: _NumberPin(number: '7', color: RecommendationPage.green)),
                Positioned(left: 438, top: 228, child: _NumberPin(number: '8', color: RecommendationPage.green)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TopRecommendationPanel extends StatelessWidget {
  const _TopRecommendationPanel();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 320,
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          const _PanelHeader(title: 'Top Recommendation (Prioritized)', subtitle: 'View All'),
          Container(
            height: 28,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            color: const Color(0xFF0A1725),
            child: const Row(
              children: [
                SizedBox(width: 28, child: Text('#', style: _tableHeader)),
                Expanded(flex: 3, child: Text('Location', style: _tableHeader)),
                Expanded(flex: 2, child: Text('Total Violations', style: _tableHeader)),
                Expanded(flex: 2, child: Text('Risk Level', style: _tableHeader)),
                Expanded(flex: 3, child: Text('Recommendation', style: _tableHeader)),
                Expanded(flex: 2, child: Text('Priority Score', style: _tableHeader)),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(14, 4, 14, 10),
              children: const [
                _RecommendationRow(no: 1, location: 'Pasar Minggu', total: '158', risk: 'High', action: 'Install ETLE Camera', score: '92', color: RecommendationPage.red),
                _RecommendationRow(no: 2, location: 'Dukuh Atas', total: '132', risk: 'High', action: 'Deploy Officer', score: '88', color: RecommendationPage.red),
                _RecommendationRow(no: 3, location: 'Blok M', total: '94', risk: 'High', action: 'Install ETLE Camera', score: '78', color: RecommendationPage.red),
                _RecommendationRow(no: 4, location: 'Tanah Abang', total: '118', risk: 'Medium', action: 'Deploy Officer', score: '72', color: RecommendationPage.orange),
                _RecommendationRow(no: 5, location: 'Kota Tua', total: '78', risk: 'Medium', action: 'Add Traffic Sign', score: '64', color: RecommendationPage.orange),
                _RecommendationRow(no: 6, location: 'Cawang', total: '56', risk: 'Medium', action: 'Deploy Officer', score: '58', color: RecommendationPage.orange),
                _RecommendationRow(no: 7, location: 'Monas', total: '44', risk: 'Low', action: 'Increase Socialization', score: '40', color: RecommendationPage.green),
                _RecommendationRow(no: 8, location: 'Jatinegara', total: '38', risk: 'Low', action: 'Add Traffic Sign', score: '32', color: RecommendationPage.green),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RecommendationDetailPanel extends StatelessWidget {
  const _RecommendationDetailPanel();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 248,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Expanded(child: Text('Recommendation Detail', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900))),
              _OutlineButton(label: 'Edit Simulation'),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Row(
              children: [
                SizedBox(
                  width: 180,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: ClipRRect(borderRadius: BorderRadius.circular(6), child: CustomPaint(painter: _StreetThumbPainter(), child: Container()))),
                      const SizedBox(height: 10),
                      const Text('Pasar Minggu', style: TextStyle(fontWeight: FontWeight.w900)),
                      const SizedBox(height: 7),
                      const Text('Jakarta Selatan', style: TextStyle(color: RecommendationPage.muted, fontSize: 12)),
                      const SizedBox(height: 12),
                      const Row(
                        children: [
                          Icon(Icons.location_on_outlined, color: RecommendationPage.blue, size: 16),
                          SizedBox(width: 6),
                          Text('View on Map', style: TextStyle(color: RecommendationPage.blue, fontSize: 12, fontWeight: FontWeight.w800)),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 22),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _DetailLine(label: 'Priority Score', value: '92 / 100', valueColor: RecommendationPage.green),
                      _DetailLine(label: 'Total Violations (7 Days)', value: '158'),
                      _DetailLine(label: 'Dominant Violation', value: 'Illegal Parking (65%)', valueColor: RecommendationPage.red),
                      _DetailLine(label: 'Peak Hours', value: '17:00 - 19:00'),
                      _DetailLine(label: 'Recommendation', value: 'Install ETLE Camera', valueColor: RecommendationPage.green),
                      _DetailLine(label: 'Expected Reduction', value: '↑ 38.6%', valueColor: RecommendationPage.green),
                      SizedBox(height: 4),
                      Text('Reason', style: TextStyle(color: RecommendationPage.muted, fontSize: 12)),
                      SizedBox(height: 5),
                      Text('Tingginya pelanggaran parkir liar pada jam sibuk menunjukkan perlunya penegakan hukum otomatis untuk efek jera yang berkelanjutan.', style: TextStyle(fontSize: 12, height: 1.35)),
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

class _RecommendationTypePanel extends StatelessWidget {
  const _RecommendationTypePanel();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 294,
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Recommendation by Type', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
                Spacer(),
                SizedBox(height: 150, child: CustomPaint(painter: _DonutPainter())),
                Spacer(),
                Divider(color: RecommendationPage.line),
                Row(children: [Text('Total'), Spacer(), Text('12', style: TextStyle(fontWeight: FontWeight.w900))]),
              ],
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                _TypeLegend(color: RecommendationPage.blue, label: 'Install ETLE Camera', value: '5 (41.7%)'),
                _TypeLegend(color: RecommendationPage.green, label: 'Deploy Officer', value: '4 (33.3%)'),
                _TypeLegend(color: RecommendationPage.orange, label: 'Add Traffic Sign', value: '2 (16.7%)'),
                _TypeLegend(color: RecommendationPage.purple, label: 'Increase Socialization', value: '1 (8.3%)'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SimulationImpactPanel extends StatelessWidget {
  const _SimulationImpactPanel();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 294,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text.rich(
            TextSpan(
              children: [
                TextSpan(text: 'Action Simulation Impact ', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
                TextSpan(text: '(If Implemented)', style: TextStyle(color: RecommendationPage.muted, fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Row(
            children: [
              _ImpactMetric(title: 'Total Violations\n(Current)', value: '1.248', color: RecommendationPage.red),
              Icon(Icons.chevron_right, color: RecommendationPage.muted),
              _ImpactMetric(title: 'Prediksi Setelah\nImplementasi', value: '845', color: RecommendationPage.green),
              Icon(Icons.chevron_right, color: RecommendationPage.muted),
              _ImpactMetric(title: 'Expected Reduction', value: '32.4%', color: RecommendationPage.green),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(child: CustomPaint(painter: _SimulationLinePainter(), child: Container())),
        ],
      ),
    );
  }
}

class _TimelinePanel extends StatelessWidget {
  const _TimelinePanel();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 220,
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: Align(alignment: Alignment.centerLeft, child: Text('Recommended Actions Timeline', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900))),
          ),
          Container(
            height: 28,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: const Row(
              children: [
                Expanded(flex: 3, child: Text('Action', style: _tableHeader)),
                Expanded(flex: 2, child: Text('Location', style: _tableHeader)),
                Expanded(flex: 2, child: Text('Type', style: _tableHeader)),
                Expanded(child: Text('Priority', style: _tableHeader)),
                Expanded(child: Text('Target Time', style: _tableHeader)),
                Expanded(child: Text('Status', style: _tableHeader)),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: const [
                _TimelineRow(action: 'Install ETLE Camera', location: 'Pasar Minggu', type: 'Infrastructure', priority: 'High', target: 'Juni 2026', status: 'Planned', color: RecommendationPage.red),
                _TimelineRow(action: 'Deploy Officer', location: 'Dukuh Atas', type: 'Enforcement', priority: 'High', target: 'Mei 2026', status: 'Planned', color: RecommendationPage.red),
                _TimelineRow(action: 'Install ETLE Camera', location: 'Blok M', type: 'Infrastructure', priority: 'High', target: 'Juni 2026', status: 'Planned', color: RecommendationPage.red),
                _TimelineRow(action: 'Deploy Officer', location: 'Tanah Abang', type: 'Enforcement', priority: 'Medium', target: 'Mei 2026', status: 'In Progress', color: RecommendationPage.orange),
                _TimelineRow(action: 'Add Traffic Sign', location: 'Kota Tua', type: 'Education', priority: 'Medium', target: 'Juni 2026', status: 'Planned', color: RecommendationPage.orange),
                _TimelineRow(action: 'Deploy Officer', location: 'Cawang', type: 'Enforcement', priority: 'Medium', target: 'Mei 2026', status: 'Planned', color: RecommendationPage.orange),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

const _tableHeader = TextStyle(color: RecommendationPage.muted, fontSize: 11, fontWeight: FontWeight.w800);

class _Panel extends StatelessWidget {
  final Widget child;
  final double? height;
  final EdgeInsetsGeometry padding;
  final Color? gradientColor;

  const _Panel({required this.child, this.height, this.padding = const EdgeInsets.all(16), this.gradientColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: RecommendationPage.line),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            RecommendationPage.panel2,
            RecommendationPage.panel,
            if (gradientColor != null) gradientColor!.withValues(alpha: 0.13) else RecommendationPage.panel,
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

class _DateButton extends StatelessWidget {
  const _DateButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      width: 246,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.04), borderRadius: BorderRadius.circular(6), border: Border.all(color: RecommendationPage.line)),
      child: const Row(
        children: [
          Expanded(child: Text('15 Mei 2026 - 21 Mei 2026', style: TextStyle(fontWeight: FontWeight.w700))),
          Icon(Icons.event, size: 16),
        ],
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
      height: 34,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.04), borderRadius: BorderRadius.circular(6), border: Border.all(color: RecommendationPage.line)),
      child: Row(
        children: [
          Expanded(child: Text(label, style: const TextStyle(fontSize: 13))),
          const Icon(Icons.keyboard_arrow_down, color: Colors.white70, size: 16),
        ],
      ),
    );
  }
}

class _PanelHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const _PanelHeader({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Expanded(child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900))),
            Text(subtitle, style: const TextStyle(color: RecommendationPage.blue, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class _RiskLegend extends StatelessWidget {
  const _RiskLegend();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: const Color(0xE60A1420), borderRadius: BorderRadius.circular(6), border: Border.all(color: RecommendationPage.line)),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Risk Level', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 12)),
          SizedBox(height: 12),
          _RiskDot(color: RecommendationPage.red, label: 'High'),
          SizedBox(height: 10),
          _RiskDot(color: RecommendationPage.orange, label: 'Medium'),
          SizedBox(height: 10),
          _RiskDot(color: RecommendationPage.green, label: 'Low'),
        ],
      ),
    );
  }
}

class _RiskDot extends StatelessWidget {
  final Color color;
  final String label;

  const _RiskDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(children: [Icon(Icons.circle, color: color, size: 12), const SizedBox(width: 8), Text(label, style: const TextStyle(fontSize: 12))]);
  }
}

class _MapLayerPanel extends StatelessWidget {
  const _MapLayerPanel();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 154,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: const Color(0xE60A1420), borderRadius: BorderRadius.circular(6), border: Border.all(color: RecommendationPage.line)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text('Map Layer', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 12)),
          SizedBox(height: 10),
          _LayerCheck(label: 'Cameras'),
          SizedBox(height: 8),
          _LayerCheck(label: 'Zones'),
          SizedBox(height: 8),
          _LayerCheck(label: 'Heatmap'),
          SizedBox(height: 14),
          Text('Violation Type', style: TextStyle(fontSize: 12)),
          SizedBox(height: 6),
          _MiniSelect(label: 'All Types'),
          SizedBox(height: 14),
          Text('Time Range', style: TextStyle(fontSize: 12)),
          SizedBox(height: 6),
          _MiniSelect(label: '7 Days'),
        ],
      ),
    );
  }
}

class _LayerCheck extends StatelessWidget {
  final String label;

  const _LayerCheck({required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(children: [const Icon(Icons.check_box, color: RecommendationPage.blue, size: 16), const SizedBox(width: 8), Text(label, style: const TextStyle(fontSize: 12))]);
  }
}

class _NumberPin extends StatelessWidget {
  final String number;
  final Color color;

  const _NumberPin({required this.number, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 48,
      decoration: BoxDecoration(color: color, borderRadius: const BorderRadius.only(topLeft: Radius.circular(19), topRight: Radius.circular(19), bottomLeft: Radius.circular(19)), border: Border.all(color: Colors.white.withValues(alpha: 0.6))),
      child: Center(child: Text(number, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900))),
    );
  }
}

class _ZoomControls extends StatelessWidget {
  const _ZoomControls();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        _ZoomButton(icon: Icons.add),
        _ZoomButton(icon: Icons.remove),
      ],
    );
  }
}

class _ZoomButton extends StatelessWidget {
  final IconData icon;

  const _ZoomButton({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.92), borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.black12)),
      child: Icon(icon, color: Colors.black87, size: 20),
    );
  }
}

class _RecommendationRow extends StatelessWidget {
  final int no;
  final String location;
  final String total;
  final String risk;
  final String action;
  final String score;
  final Color color;

  const _RecommendationRow({required this.no, required this.location, required this.total, required this.risk, required this.action, required this.score, required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 28,
      child: Row(
        children: [
          SizedBox(width: 28, child: Text('$no', style: const TextStyle(fontSize: 12))),
          Expanded(flex: 3, child: Text(location, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800))),
          Expanded(flex: 2, child: Text(total, style: const TextStyle(fontSize: 12))),
          Expanded(flex: 2, child: Align(alignment: Alignment.centerLeft, child: _RiskChip(label: risk, color: color))),
          Expanded(flex: 3, child: Text(action, style: const TextStyle(fontSize: 12))),
          Expanded(flex: 2, child: Text(score, style: const TextStyle(fontSize: 12))),
        ],
      ),
    );
  }
}

class _RiskChip extends StatelessWidget {
  final String label;
  final Color color;

  const _RiskChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.10), borderRadius: BorderRadius.circular(5), border: Border.all(color: color.withValues(alpha: 0.35))),
      child: Text(label, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w900)),
    );
  }
}

class _OutlineButton extends StatelessWidget {
  final String label;

  const _OutlineButton({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(color: RecommendationPage.purple.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(5), border: Border.all(color: RecommendationPage.purple.withValues(alpha: 0.55))),
      child: Center(child: Text(label, style: const TextStyle(color: RecommendationPage.purple, fontSize: 12, fontWeight: FontWeight.w900))),
    );
  }
}

class _DetailLine extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _DetailLine({required this.label, required this.value, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        children: [
          SizedBox(width: 132, child: Text(label, style: const TextStyle(color: RecommendationPage.muted, fontSize: 12))),
          Expanded(child: Text(value, style: TextStyle(color: valueColor ?? Colors.white, fontSize: 12, fontWeight: FontWeight.w800))),
        ],
      ),
    );
  }
}

class _TypeLegend extends StatelessWidget {
  final Color color;
  final String label;
  final String value;

  const _TypeLegend({required this.color, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(width: 12, height: 12, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3))),
          const SizedBox(width: 9),
          Expanded(child: Text('$label\n$value', style: const TextStyle(fontSize: 12, height: 1.25))),
        ],
      ),
    );
  }
}

class _ImpactMetric extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const _ImpactMetric({required this.title, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: RecommendationPage.muted, fontSize: 12, height: 1.25)),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(color: color, fontSize: 22, fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }
}

class _TimelineRow extends StatelessWidget {
  final String action;
  final String location;
  final String type;
  final String priority;
  final String target;
  final String status;
  final Color color;

  const _TimelineRow({required this.action, required this.location, required this.type, required this.priority, required this.target, required this.status, required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 24,
      child: Row(
        children: [
          Expanded(flex: 3, child: Text(action, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11))),
          Expanded(flex: 2, child: Text(location, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11))),
          Expanded(flex: 2, child: Text(type, overflow: TextOverflow.ellipsis, style: const TextStyle(color: RecommendationPage.muted, fontSize: 11))),
          Expanded(child: Align(alignment: Alignment.centerLeft, child: _RiskChip(label: priority, color: color))),
          Expanded(child: Text(target, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11))),
          Expanded(child: _StatusChip(status: status)),
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String status;

  const _StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    final color = status == 'In Progress' ? RecommendationPage.orange : RecommendationPage.blue;
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
        decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(5), border: Border.all(color: color.withValues(alpha: 0.35))),
        child: Text(status, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w900)),
      ),
    );
  }
}

class _DarkMapPainter extends CustomPainter {
  const _DarkMapPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..color = const Color(0xFF112131),
    );
    final rng = math.Random(18);
    final minor = Paint()
      ..color = Colors.white.withValues(alpha: 0.10)
      ..strokeWidth = 1;
    final major = Paint()
      ..color = Colors.white.withValues(alpha: 0.20)
      ..strokeWidth = 2;
    for (var i = 0; i < 34; i++) {
      final y = rng.nextDouble() * size.height;
      canvas.drawLine(Offset(0, y), Offset(size.width, (y + rng.nextDouble() * 100 - 50).clamp(0, size.height).toDouble()), minor);
    }
    for (var i = 0; i < 24; i++) {
      final x = rng.nextDouble() * size.width;
      canvas.drawLine(Offset(x, 0), Offset((x + rng.nextDouble() * 100 - 50).clamp(0, size.width).toDouble(), size.height), minor);
    }
    canvas.drawLine(Offset(size.width * 0.10, size.height * 0.66), Offset(size.width * 0.78, size.height * 0.12), major);
    canvas.drawLine(Offset(size.width * 0.32, 0), Offset(size.width * 0.64, size.height), major);
    canvas.drawLine(Offset(0, size.height * 0.30), Offset(size.width, size.height * 0.48), major);
    _label(canvas, 'KOTA TUA', Offset(size.width * 0.47, size.height * 0.07));
    _label(canvas, 'DUKUH ATAS', Offset(size.width * 0.43, size.height * 0.30));
    _label(canvas, 'TANAH ABANG', Offset(size.width * 0.16, size.height * 0.43));
    _label(canvas, 'BLOK M', Offset(size.width * 0.30, size.height * 0.76));
    _label(canvas, 'PASAR MINGGU', Offset(size.width * 0.46, size.height * 0.94));
    _label(canvas, 'CAWANG', Offset(size.width * 0.76, size.height * 0.64));
  }

  void _label(Canvas canvas, String text, Offset offset) {
    final tp = TextPainter(text: TextSpan(text: text, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w900, letterSpacing: 0.5)), textDirection: TextDirection.ltr)..layout();
    tp.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _HotspotHeatPainter extends CustomPainter {
  const _HotspotHeatPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final points = [
      (0.53, 0.43, 90.0),
      (0.52, 0.83, 88.0),
      (0.34, 0.64, 72.0),
      (0.32, 0.36, 66.0),
      (0.47, 0.15, 58.0),
      (0.66, 0.62, 60.0),
      (0.72, 0.38, 48.0),
      (0.45, 0.54, 36.0),
    ];
    for (final point in points) {
      final center = Offset(size.width * point.$1, size.height * point.$2);
      canvas.drawCircle(
        center,
        point.$3,
        Paint()
          ..shader = RadialGradient(
            colors: [
              RecommendationPage.red.withValues(alpha: 0.86),
              RecommendationPage.orange.withValues(alpha: 0.65),
              const Color(0xFFFFD037).withValues(alpha: 0.42),
              RecommendationPage.green.withValues(alpha: 0.22),
              Colors.transparent,
            ],
          ).createShader(Rect.fromCircle(center: center, radius: point.$3)),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _StreetThumbPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = const LinearGradient(colors: [Color(0xFF344C58), Color(0xFF6E7A68), Color(0xFF263039)]).createShader(Offset.zero & size),
    );
    final road = Path()
      ..moveTo(size.width * 0.24, 0)
      ..lineTo(size.width * 0.72, size.height)
      ..lineTo(size.width * 0.10, size.height)
      ..lineTo(size.width * 0.46, 0)
      ..close();
    canvas.drawPath(
      road,
      Paint()
        ..color = const Color(0xFF333A42),
    );
    for (var i = 0; i < 4; i++) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(size.width * (0.26 + i * 0.15), size.height * (0.50 + i * 0.05)), width: 36, height: 20), const Radius.circular(4)),
        Paint()
          ..color = i == 1 ? const Color(0xFF1B6CB6) : Colors.white,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _DonutPainter extends CustomPainter {
  const _DonutPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;
    final parts = [(0.417, RecommendationPage.blue), (0.333, RecommendationPage.green), (0.167, RecommendationPage.orange), (0.083, RecommendationPage.purple)];
    var start = -math.pi / 2;
    for (final part in parts) {
      final sweep = part.$1 * math.pi * 2;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        start,
        sweep,
        true,
        Paint()
          ..color = part.$2,
      );
      start += sweep;
    }
    canvas.drawCircle(
      center,
      radius * 0.56,
      Paint()
        ..color = RecommendationPage.panel,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SimulationLinePainter extends CustomPainter {
  const _SimulationLinePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final grid = Paint()
      ..color = Colors.white.withValues(alpha: 0.08)
      ..strokeWidth = 1;
    for (var i = 0; i <= 3; i++) {
      final y = i / 3 * size.height;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }
    _drawLine(canvas, size, [1600, 1500, 1490, 1580, 1490, 1380, 1450], 2000, RecommendationPage.red);
    _drawLine(canvas, size, [1080, 900, 870, 950, 890, 760, 845], 2000, RecommendationPage.green);
    _label(canvas, 'Tanpa Implementasi', Offset(size.width * 0.28, 0), RecommendationPage.red);
    _label(canvas, 'Dengan Implementasi', Offset(size.width * 0.60, 0), RecommendationPage.green);
  }

  void _drawLine(Canvas canvas, Size size, List<double> values, double max, Color color) {
    final path = Path();
    for (var i = 0; i < values.length; i++) {
      final x = i / (values.length - 1) * size.width;
      final y = size.height - values[i] / max * size.height;
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
      canvas.drawCircle(
        Offset(x, y),
        4,
        Paint()
          ..color = color,
      );
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  void _label(Canvas canvas, String text, Offset offset, Color color) {
    final tp = TextPainter(text: TextSpan(text: text, style: TextStyle(color: Colors.white, fontSize: 11)), textDirection: TextDirection.ltr)..layout();
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(offset.dx - 18, offset.dy + 2, 18, 5), const Radius.circular(4)),
      Paint()
        ..color = color,
    );
    tp.paint(canvas, Offset(offset.dx + 6, offset.dy - 4));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
