import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_dashboard/routes/app_routes.dart';

class HeatmapPage extends StatefulWidget {
  const HeatmapPage({super.key});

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
  State<HeatmapPage> createState() => _HeatmapPageState();
}

class _HeatmapPageState extends State<HeatmapPage> {
  String selectedType = 'All Types';

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 1180;

    return Scaffold(
      backgroundColor: HeatmapPage.bg,
      body: Row(
        children: [
          if (!compact) const _HeatmapSidebar(),
          Expanded(
            child: Column(
              children: [
                _TopBar(compact: compact),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: compact
                        ? _CompactHeatmap(selectedType: selectedType, onTypeChanged: (value) => setState(() => selectedType = value))
                        : _WideHeatmap(selectedType: selectedType, onTypeChanged: (value) => setState(() => selectedType = value)),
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

class _WideHeatmap extends StatelessWidget {
  final String selectedType;
  final ValueChanged<String> onTypeChanged;

  const _WideHeatmap({required this.selectedType, required this.onTypeChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _FilterPanel(),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 7, child: _MapPanel(selectedType: selectedType, onTypeChanged: onTypeChanged)),
            const SizedBox(width: 14),
            const SizedBox(width: 462, child: _RightColumn()),
          ],
        ),
      ],
    );
  }
}

class _CompactHeatmap extends StatelessWidget {
  final String selectedType;
  final ValueChanged<String> onTypeChanged;

  const _CompactHeatmap({required this.selectedType, required this.onTypeChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _FilterPanel(),
        const SizedBox(height: 10),
        _MapPanel(selectedType: selectedType, onTypeChanged: onTypeChanged),
        const SizedBox(height: 14),
        const _RightColumn(),
      ],
    );
  }
}

class _HeatmapSidebar extends StatelessWidget {
  const _HeatmapSidebar();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 218,
      decoration: const BoxDecoration(
        color: HeatmapPage.side,
        border: Border(right: BorderSide(color: HeatmapPage.line)),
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
                      Text('Traffic AI', style: TextStyle(color: HeatmapPage.blue, fontSize: 13, fontWeight: FontWeight.w800)),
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
                _SideItem(icon: Icons.location_on_outlined, label: 'Heatmap', route: AppRoutes.heatmap, active: true),
                _SideItem(icon: Icons.bar_chart_outlined, label: 'Analytics', route: AppRoutes.analytics),
                _SideItem(icon: Icons.lightbulb_outline, label: 'Recommendations', route: AppRoutes.recommendations),
                _SideItem(icon: Icons.description_outlined, label: 'Executive Summary', route: AppRoutes.executiveSummary),
                SizedBox(height: 20),
                Divider(color: HeatmapPage.line),
                Padding(
                  padding: EdgeInsets.fromLTRB(12, 12, 0, 14),
                  child: Text('MANAGEMENT', style: TextStyle(color: HeatmapPage.muted, fontSize: 11, fontWeight: FontWeight.w800)),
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
              border: Border.all(color: HeatmapPage.line),
            ),
            child: const Row(
              children: [
                Icon(Icons.shield_outlined, color: HeatmapPage.blue, size: 34),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('DISHUB', style: TextStyle(fontWeight: FontWeight.w900)),
                      Text('DKI JAKARTA', style: TextStyle(fontWeight: FontWeight.w700)),
                      Text('Smart City Initiative', style: TextStyle(color: HeatmapPage.muted, fontSize: 11)),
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
        leading: Icon(icon, color: active ? Colors.white : HeatmapPage.muted, size: 20),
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
      height: 74,
      padding: EdgeInsets.symmetric(horizontal: compact ? 16 : 28),
      decoration: const BoxDecoration(
        color: HeatmapPage.bg,
        border: Border(bottom: BorderSide(color: HeatmapPage.line)),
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
                Text('Heatmap', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
                SizedBox(height: 6),
                Row(
                  children: [
                    Text('Dashboard', style: TextStyle(color: Colors.white70, fontSize: 13)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Icon(Icons.chevron_right, color: HeatmapPage.muted, size: 15),
                    ),
                    Text('Heatmap', style: TextStyle(color: Colors.white70, fontSize: 13)),
                  ],
                ),
              ],
            ),
          ),
          if (!compact) ...[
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
            Container(width: 1, height: 34, color: HeatmapPage.line),
            const SizedBox(width: 22),
            Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.notifications_none, size: 24),
                Positioned(
                  right: -7,
                  top: -8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                    decoration: BoxDecoration(color: HeatmapPage.red, borderRadius: BorderRadius.circular(8)),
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
                Text('Administrator', style: TextStyle(color: HeatmapPage.muted, fontSize: 12)),
              ],
            ),
            const SizedBox(width: 28),
            const Icon(Icons.keyboard_arrow_down, color: Colors.white70),
          ],
        ],
      ),
    );
  }
}

class _FilterPanel extends StatelessWidget {
  const _FilterPanel();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 82,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: const [
            SizedBox(width: 236, child: _LabeledSelect(label: 'Date Range', value: '15 Mei 2026 - 21 Mei 2026', icon: Icons.event)),
            SizedBox(width: 12),
            SizedBox(width: 180, child: _LabeledSelect(label: 'Violation Type', value: 'All Types', icon: Icons.keyboard_arrow_down)),
            SizedBox(width: 12),
            SizedBox(width: 170, child: _LabeledSelect(label: 'Zone', value: 'All Zones', icon: Icons.keyboard_arrow_down)),
            SizedBox(width: 12),
            SizedBox(width: 150, child: _LabeledSelect(label: 'Camera', value: 'All Cameras', icon: Icons.keyboard_arrow_down)),
            SizedBox(width: 16),
            _FilterButton(),
            SizedBox(width: 10),
            _ResetButton(),
          ],
        ),
      ),
    );
  }
}

class _MapPanel extends StatelessWidget {
  final String selectedType;
  final ValueChanged<String> onTypeChanged;

  const _MapPanel({required this.selectedType, required this.onTypeChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _Panel(
          height: 720,
          padding: EdgeInsets.zero,
          child: Stack(
            fit: StackFit.expand,
            children: [
              const CustomPaint(painter: _OsmJakartaPainter()),
              CustomPaint(painter: _HeatLayerPainter(type: selectedType)),
              const Positioned(left: 22, top: 18, child: _MapModeToggle()),
              const Positioned(right: 20, top: 28, child: _RiskLegend()),
              const Positioned(left: 22, bottom: 22, child: _DensityLegend()),
              const Positioned(right: 26, bottom: 44, child: _ZoomControls()),
              const Positioned(left: 212, top: 150, child: _CameraMarker(color: HeatmapPage.red)),
              const Positioned(left: 446, top: 128, child: _CameraMarker(color: HeatmapPage.orange)),
              const Positioned(left: 588, top: 246, child: _CameraMarker(color: HeatmapPage.blue)),
              const Positioned(left: 292, top: 330, child: _CameraMarker(color: HeatmapPage.red)),
              const Positioned(left: 510, top: 462, child: _CameraMarker(color: HeatmapPage.red)),
              const Positioned(left: 685, top: 390, child: _CameraMarker(color: HeatmapPage.orange)),
            ],
          ),
        ),
        const SizedBox(height: 18),
        _TypeFilterPanel(selectedType: selectedType, onTypeChanged: onTypeChanged),
      ],
    );
  }
}

class _RightColumn extends StatelessWidget {
  const _RightColumn();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        _SummaryPanel(),
        SizedBox(height: 12),
        _HotspotPanel(),
        SizedBox(height: 12),
        _HourlyPanel(),
        SizedBox(height: 12),
        _AboutPanel(),
      ],
    );
  }
}

class _SummaryPanel extends StatelessWidget {
  const _SummaryPanel();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 228,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text.rich(
            TextSpan(
              children: [
                TextSpan(text: 'Heatmap Summary ', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900)),
                TextSpan(text: '(Selected Period)', style: TextStyle(color: HeatmapPage.muted, fontSize: 11)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: const [
              Expanded(child: _SummaryCard(title: 'Total Violations', value: '1.248', delta: '+18.2%', color: HeatmapPage.purple, spark: [11, 18, 16, 31, 22, 39])),
              SizedBox(width: 10),
              Expanded(child: _SummaryCard(title: 'High Risk Areas', value: '23', delta: '+4', color: HeatmapPage.red, spark: [20, 14, 12, 15, 28, 16])),
              SizedBox(width: 10),
              Expanded(child: _SummaryCard(title: 'Medium Risk Areas', value: '47', delta: '-5', color: HeatmapPage.orange, spark: [8, 11, 10, 17, 14, 24])),
            ],
          ),
          const SizedBox(height: 10),
          const SizedBox(width: 150, child: _SummaryCard(title: 'Low Risk Areas', value: '18 -2', delta: '', color: HeatmapPage.green, spark: [6, 9, 7, 11, 8, 12])),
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
      ('Pasar Minggu', 'Jakarta Selatan', '158', 'High', HeatmapPage.red),
      ('Dukuh Atas', 'Jakarta Pusat', '132', 'High', HeatmapPage.red),
      ('Tanah Abang', 'Jakarta Pusat', '118', 'High', HeatmapPage.red),
      ('Blok M', 'Jakarta Selatan', '94', 'Medium', HeatmapPage.orange),
      ('Kota Tua', 'Jakarta Barat', '78', 'Medium', HeatmapPage.orange),
    ];

    return _Panel(
      height: 260,
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          const _PanelHeader(title: 'Top 5 Hotspot Locations', action: 'View All'),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
              itemCount: rows.length,
              separatorBuilder: (context, index) => Divider(height: 1, color: Colors.white.withValues(alpha: 0.07)),
              itemBuilder: (context, index) {
                final row = rows[index];
                return SizedBox(
                  height: 42,
                  child: Row(
                    children: [
                      Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.10), borderRadius: BorderRadius.circular(6)),
                        child: Center(child: Text('${index + 1}', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12))),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(row.$1, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12)),
                            Text(row.$2, style: const TextStyle(color: HeatmapPage.muted, fontSize: 11)),
                          ],
                        ),
                      ),
                      SizedBox(width: 54, child: Text(row.$3, style: const TextStyle(fontWeight: FontWeight.w900), textAlign: TextAlign.right)),
                      const SizedBox(width: 18),
                      Container(
                        width: 60,
                        height: 28,
                        decoration: BoxDecoration(color: row.$5.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(5), border: Border.all(color: row.$5.withValues(alpha: 0.35))),
                        child: Center(child: Text(row.$4, style: TextStyle(color: row.$5, fontSize: 12, fontWeight: FontWeight.w900))),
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

class _HourlyPanel extends StatelessWidget {
  const _HourlyPanel();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 220,
      child: Column(
        children: [
          const _PanelTitleRow(title: 'Violations by Hour (Average)', action: 'View All'),
          const SizedBox(height: 12),
          Expanded(child: CustomPaint(painter: _HourlyChartPainter(), child: Container())),
        ],
      ),
    );
  }
}

class _AboutPanel extends StatelessWidget {
  const _AboutPanel();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 112,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Icon(Icons.info_outline, color: HeatmapPage.blue),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('About Heatmap', style: TextStyle(fontWeight: FontWeight.w900)),
                SizedBox(height: 18),
                Text(
                  'Heatmap menunjukkan konsentrasi pelanggaran lalu lintas berdasarkan lokasi dan periode yang dipilih.',
                  style: TextStyle(color: Colors.white70, fontSize: 13, height: 1.45),
                ),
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
  final EdgeInsetsGeometry padding;

  const _Panel({required this.child, this.height, this.padding = const EdgeInsets.all(16)});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: HeatmapPage.line),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [HeatmapPage.panel2, HeatmapPage.panel],
        ),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.18), blurRadius: 18, offset: const Offset(0, 10)),
        ],
      ),
      child: child,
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
        Text(label, style: const TextStyle(color: HeatmapPage.muted, fontSize: 12)),
        const SizedBox(height: 5),
        Container(
          height: 34,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.04), borderRadius: BorderRadius.circular(6), border: Border.all(color: HeatmapPage.line)),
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

class _FilterButton extends StatelessWidget {
  const _FilterButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF365DFF), Color(0xFF294BFF)]), borderRadius: BorderRadius.circular(6)),
      child: const Row(
        children: [
          Icon(Icons.filter_alt_outlined, size: 16),
          SizedBox(width: 7),
          Text('Filter', style: TextStyle(fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }
}

class _ResetButton extends StatelessWidget {
  const _ResetButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.04), borderRadius: BorderRadius.circular(6), border: Border.all(color: HeatmapPage.line)),
      child: const Row(
        children: [
          Icon(Icons.restart_alt, color: HeatmapPage.blue, size: 16),
          SizedBox(width: 7),
          Text('Reset', style: TextStyle(fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }
}

class _MapModeToggle extends StatelessWidget {
  const _MapModeToggle();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 32,
      decoration: BoxDecoration(color: const Color(0xD90C1724), borderRadius: BorderRadius.circular(5), border: Border.all(color: HeatmapPage.line)),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 30,
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4)),
            child: const Center(child: Text('Map', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w900))),
          ),
          const SizedBox(width: 12),
          const Padding(
            padding: EdgeInsets.only(right: 12),
            child: Text('Satellite', style: TextStyle(color: Colors.white70, fontSize: 12)),
          ),
        ],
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
      decoration: BoxDecoration(color: const Color(0xE60A1420), borderRadius: BorderRadius.circular(6), border: Border.all(color: HeatmapPage.line)),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Risk Level', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 12)),
          SizedBox(height: 12),
          _RiskItem(color: HeatmapPage.red, label: 'High'),
          SizedBox(height: 10),
          _RiskItem(color: HeatmapPage.orange, label: 'Medium'),
          SizedBox(height: 10),
          _RiskItem(color: HeatmapPage.green, label: 'Low'),
        ],
      ),
    );
  }
}

class _RiskItem extends StatelessWidget {
  final Color color;
  final String label;

  const _RiskItem({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.circle, color: color, size: 12),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class _DensityLegend extends StatelessWidget {
  const _DensityLegend();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 208,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: const Color(0xE60A1420), borderRadius: BorderRadius.circular(6), border: Border.all(color: HeatmapPage.line)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Violation Density', style: TextStyle(fontWeight: FontWeight.w900)),
          const SizedBox(height: 12),
          Container(
            height: 18,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              gradient: const LinearGradient(colors: [HeatmapPage.green, Color(0xFFFFD037), HeatmapPage.orange, HeatmapPage.red]),
            ),
          ),
          const SizedBox(height: 8),
          const Row(
            children: [
              Text('Low', style: TextStyle(fontSize: 11)),
              Spacer(),
              Text('High', style: TextStyle(fontSize: 11)),
            ],
          ),
        ],
      ),
    );
  }
}

class _ZoomControls extends StatelessWidget {
  const _ZoomControls();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _ZoomButton(icon: Icons.my_location),
        const SizedBox(height: 12),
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
      child: Icon(icon, color: Colors.black87, size: 19),
    );
  }
}

class _CameraMarker extends StatelessWidget {
  final Color color;

  const _CameraMarker({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(color: color.withValues(alpha: 0.96), shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
      child: const Icon(Icons.videocam, color: Colors.black87, size: 14),
    );
  }
}

class _TypeFilterPanel extends StatelessWidget {
  final String selectedType;
  final ValueChanged<String> onTypeChanged;

  const _TypeFilterPanel({required this.selectedType, required this.onTypeChanged});

  @override
  Widget build(BuildContext context) {
    const filters = [
      ('All Types', Icons.public, HeatmapPage.blue),
      ('Illegal Parking', Icons.local_parking, HeatmapPage.red),
      ('Bus Lane Violation', Icons.directions_bus, HeatmapPage.orange),
      ('Bicycle Lane Violation', Icons.pedal_bike, HeatmapPage.green),
      ('Long Stop Violation', Icons.stop_circle_outlined, HeatmapPage.purple),
    ];

    return _Panel(
      height: 104,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text.rich(
            TextSpan(
              children: [
                TextSpan(text: 'Filter by Violation Type ', style: TextStyle(fontWeight: FontWeight.w900)),
                TextSpan(text: '(On Map)', style: TextStyle(color: HeatmapPage.muted, fontSize: 11)),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                final filter = filters[index];
                final selected = selectedType == filter.$1;
                return InkWell(
                  onTap: () => onTypeChanged(filter.$1),
                  borderRadius: BorderRadius.circular(6),
                  child: Container(
                    height: 38,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: selected ? HeatmapPage.blue : Colors.white.withValues(alpha: 0.04),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: selected ? HeatmapPage.blue : HeatmapPage.line),
                    ),
                    child: Row(
                      children: [
                        Icon(filter.$2, color: selected ? Colors.white : filter.$3, size: 17),
                        const SizedBox(width: 9),
                        Text(filter.$1, style: const TextStyle(fontWeight: FontWeight.w800)),
                      ],
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) => const SizedBox(width: 10),
              itemCount: filters.length,
            ),
          ),
        ],
      ),
    );
  }
}

class _PanelHeader extends StatelessWidget {
  final String title;
  final String? action;

  const _PanelHeader({required this.title, this.action});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Expanded(child: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900))),
            if (action != null) Text(action!, style: const TextStyle(color: HeatmapPage.blue, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class _PanelTitleRow extends StatelessWidget {
  final String title;
  final String? action;

  const _PanelTitleRow({required this.title, this.action});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w900))),
        if (action != null) Text(action!, style: const TextStyle(color: HeatmapPage.blue, fontSize: 12)),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final String delta;
  final Color color;
  final List<double> spark;

  const _SummaryCard({required this.title, required this.value, required this.delta, required this.color, required this.spark});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 84,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.06), borderRadius: BorderRadius.circular(6), border: Border.all(color: color.withValues(alpha: 0.25))),
      child: Stack(
        children: [
          Positioned(right: 0, bottom: 2, width: 48, height: 28, child: CustomPaint(painter: _MiniSparkPainter(values: spark, color: color))),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              Text(value, style: TextStyle(color: color, fontSize: 22, fontWeight: FontWeight.w900, height: 0.9)),
              const SizedBox(height: 8),
              Text(delta.isEmpty ? 'vs last 7 days' : '$delta\nvs last 7 days', style: TextStyle(color: color, fontSize: 10, height: 1.15)),
            ],
          ),
        ],
      ),
    );
  }
}

class _OsmJakartaPainter extends CustomPainter {
  const _OsmJakartaPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = const Color(0xFF112131));
    final rng = math.Random(10);
    final minorRoad = Paint()
      ..color = Colors.white.withValues(alpha: 0.10)
      ..strokeWidth = 1;
    final majorRoad = Paint()
      ..color = Colors.white.withValues(alpha: 0.22)
      ..strokeWidth = 2.2;
    final green = Paint()..color = const Color(0xFF143B2D).withValues(alpha: 0.55);

    for (var i = 0; i < 30; i++) {
      final y = rng.nextDouble() * size.height;
      canvas.drawLine(Offset(0, y), Offset(size.width, (y + rng.nextDouble() * 120 - 60).clamp(0, size.height).toDouble()), minorRoad);
    }
    for (var i = 0; i < 22; i++) {
      final x = rng.nextDouble() * size.width;
      canvas.drawLine(Offset(x, 0), Offset((x + rng.nextDouble() * 120 - 60).clamp(0, size.width).toDouble(), size.height), minorRoad);
    }
    for (final road in [
      (Offset(size.width * 0.08, size.height * 0.62), Offset(size.width * 0.78, size.height * 0.10)),
      (Offset(size.width * 0.28, 0), Offset(size.width * 0.64, size.height)),
      (Offset(0, size.height * 0.28), Offset(size.width, size.height * 0.44)),
      (Offset(size.width * 0.12, size.height), Offset(size.width * 0.92, size.height * 0.24)),
    ]) {
      canvas.drawLine(road.$1, road.$2, majorRoad);
    }
    for (var i = 0; i < 10; i++) {
      canvas.drawOval(Rect.fromCenter(center: Offset(rng.nextDouble() * size.width, rng.nextDouble() * size.height), width: 90 + rng.nextDouble() * 120, height: 40 + rng.nextDouble() * 80), green);
    }

    final labels = [
      ('KOTA TUA', Offset(size.width * 0.50, size.height * 0.06)),
      ('DUKUH ATAS', Offset(size.width * 0.62, size.height * 0.28)),
      ('MONAS', Offset(size.width * 0.48, size.height * 0.41)),
      ('MENTENG', Offset(size.width * 0.48, size.height * 0.49)),
      ('TANAH ABANG', Offset(size.width * 0.25, size.height * 0.37)),
      ('BLOK M', Offset(size.width * 0.34, size.height * 0.62)),
      ('PASAR MINGGU', Offset(size.width * 0.48, size.height * 0.82)),
      ('CIWANG', Offset(size.width * 0.75, size.height * 0.60)),
    ];
    for (final label in labels) {
      final painter = TextPainter(
        text: TextSpan(text: label.$1, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w900, letterSpacing: 0.5)),
        textDirection: TextDirection.ltr,
      )..layout();
      painter.paint(canvas, label.$2);
    }

    canvas.drawRect(Offset.zero & size, Paint()..color = Colors.black.withValues(alpha: 0.08));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _HeatLayerPainter extends CustomPainter {
  final String type;

  const _HeatLayerPainter({required this.type});

  @override
  void paint(Canvas canvas, Size size) {
    final points = [
      (0.18, 0.42, 66.0),
      (0.28, 0.30, 42.0),
      (0.30, 0.76, 38.0),
      (0.43, 0.48, 72.0),
      (0.50, 0.64, 88.0),
      (0.58, 0.38, 72.0),
      (0.62, 0.72, 86.0),
      (0.72, 0.18, 58.0),
      (0.75, 0.46, 44.0),
      (0.80, 0.64, 42.0),
      (0.52, 0.12, 54.0),
      (0.36, 0.20, 32.0),
      (0.55, 0.78, 44.0),
      (0.66, 0.26, 36.0),
    ];

    final multiplier = switch (type) {
      'Illegal Parking' => 1.0,
      'Bus Lane Violation' => 0.72,
      'Bicycle Lane Violation' => 0.58,
      'Long Stop Violation' => 0.48,
      _ => 1.0,
    };

    for (final point in points) {
      final center = Offset(size.width * point.$1, size.height * point.$2);
      final radius = point.$3 * multiplier;
      final rect = Rect.fromCircle(center: center, radius: radius);
      canvas.drawCircle(
        center,
        radius,
        Paint()
          ..shader = RadialGradient(
            colors: [
              HeatmapPage.red.withValues(alpha: 0.88),
              HeatmapPage.orange.withValues(alpha: 0.72),
              const Color(0xFFFFD037).withValues(alpha: 0.48),
              HeatmapPage.green.withValues(alpha: 0.28),
              Colors.transparent,
            ],
          ).createShader(rect),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _HeatLayerPainter oldDelegate) => oldDelegate.type != type;
}

class _MiniSparkPainter extends CustomPainter {
  final List<double> values;
  final Color color;

  const _MiniSparkPainter({required this.values, required this.color});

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
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
  }

  @override
  bool shouldRepaint(covariant _MiniSparkPainter oldDelegate) => false;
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
    final values = [22, 9, 6, 8, 18, 16, 32, 48, 39, 43, 58, 44, 50, 55, 71, 74, 66, 96, 78, 64, 56, 48, 24, 16];
    final path = Path();
    for (var i = 0; i < values.length; i++) {
      final x = i / (values.length - 1) * size.width;
      final y = size.height - values[i] / 125 * size.height;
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
    canvas.drawPath(fill, Paint()..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [HeatmapPage.purple.withValues(alpha: 0.45), Colors.transparent]).createShader(Offset.zero & size));
    canvas.drawPath(
      path,
      Paint()
        ..color = HeatmapPage.purple
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    final painter = TextPainter(
      text: const TextSpan(text: '18:00\nAvg Violations: 112', style: TextStyle(color: Colors.white, fontSize: 11, height: 1.4)),
      textDirection: TextDirection.ltr,
    )..layout();
    final labelRect = RRect.fromRectAndRadius(Rect.fromLTWH(size.width * 0.62, 0, 110, 46), const Radius.circular(5));
    canvas.drawRRect(labelRect, Paint()..color = const Color(0xD90A1420));
    painter.paint(canvas, Offset(size.width * 0.64, 7));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
