import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_dashboard/routes/app_routes.dart';

class ViolationsPage extends StatefulWidget {
  const ViolationsPage({super.key});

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
  State<ViolationsPage> createState() => _ViolationsPageState();
}

class _ViolationsPageState extends State<ViolationsPage> {
  int selectedIndex = 0;
  String query = '';
  String typeFilter = 'All Violation Types';
  String locationFilter = 'All Locations';
  String statusFilter = 'All Status';

  List<_ViolationRowData> get filteredRows {
    return _ViolationListPanel.allRows.where((row) {
      final q = query.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          row.plate.toLowerCase().contains(q) ||
          row.vehicle.toLowerCase().contains(q) ||
          row.location.toLowerCase().contains(q);
      final matchesType = typeFilter == 'All Violation Types' || row.violation == typeFilter;
      final matchesLocation = locationFilter == 'All Locations' || row.location == locationFilter;
      final matchesStatus = statusFilter == 'All Status' || row.status == statusFilter;
      return matchesQuery && matchesType && matchesLocation && matchesStatus;
    }).toList();
  }

  _ViolationRowData get selectedRow {
    final rows = filteredRows;
    if (rows.isEmpty) return _ViolationListPanel.allRows.first;
    return rows[selectedIndex.clamp(0, rows.length - 1).toInt()];
  }

  void resetFilters() {
    setState(() {
      query = '';
      typeFilter = 'All Violation Types';
      locationFilter = 'All Locations';
      statusFilter = 'All Status';
      selectedIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 1180;
    final rows = filteredRows;

    return Scaffold(
      backgroundColor: ViolationsPage.bg,
      body: Row(
        children: [
          if (!compact) const _ViolationsSidebar(),
          Expanded(
            child: Column(
              children: [
                _TopBar(compact: compact),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: compact
                        ? _CompactViolations(
                            rows: rows,
                            selectedRow: selectedRow,
                            selectedIndex: selectedIndex,
                            query: query,
                            typeFilter: typeFilter,
                            locationFilter: locationFilter,
                            statusFilter: statusFilter,
                            onQueryChanged: (value) => setState(() {
                              query = value;
                              selectedIndex = 0;
                            }),
                            onTypeChanged: (value) => setState(() {
                              typeFilter = value;
                              selectedIndex = 0;
                            }),
                            onLocationChanged: (value) => setState(() {
                              locationFilter = value;
                              selectedIndex = 0;
                            }),
                            onStatusChanged: (value) => setState(() {
                              statusFilter = value;
                              selectedIndex = 0;
                            }),
                            onReset: resetFilters,
                            onSelected: (index) => setState(() => selectedIndex = index),
                          )
                        : _WideViolations(
                            rows: rows,
                            selectedRow: selectedRow,
                            selectedIndex: selectedIndex,
                            query: query,
                            typeFilter: typeFilter,
                            locationFilter: locationFilter,
                            statusFilter: statusFilter,
                            onQueryChanged: (value) => setState(() {
                              query = value;
                              selectedIndex = 0;
                            }),
                            onTypeChanged: (value) => setState(() {
                              typeFilter = value;
                              selectedIndex = 0;
                            }),
                            onLocationChanged: (value) => setState(() {
                              locationFilter = value;
                              selectedIndex = 0;
                            }),
                            onStatusChanged: (value) => setState(() {
                              statusFilter = value;
                              selectedIndex = 0;
                            }),
                            onReset: resetFilters,
                            onSelected: (index) => setState(() => selectedIndex = index),
                          ),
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

class _WideViolations extends StatelessWidget {
  final List<_ViolationRowData> rows;
  final _ViolationRowData selectedRow;
  final int selectedIndex;
  final String query;
  final String typeFilter;
  final String locationFilter;
  final String statusFilter;
  final ValueChanged<String> onQueryChanged;
  final ValueChanged<String> onTypeChanged;
  final ValueChanged<String> onLocationChanged;
  final ValueChanged<String> onStatusChanged;
  final VoidCallback onReset;
  final ValueChanged<int> onSelected;

  const _WideViolations({
    required this.rows,
    required this.selectedRow,
    required this.selectedIndex,
    required this.query,
    required this.typeFilter,
    required this.locationFilter,
    required this.statusFilter,
    required this.onQueryChanged,
    required this.onTypeChanged,
    required this.onLocationChanged,
    required this.onStatusChanged,
    required this.onReset,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Row(
          children: [
            Expanded(child: _KpiCard(title: 'TOTAL VIOLATIONS', value: '124', sub: '+18% dari kemarin', icon: Icons.assignment_outlined, color: ViolationsPage.purple)),
            SizedBox(width: 12),
            Expanded(child: _KpiCard(title: 'ILLEGAL PARKING', value: '65', sub: '52.4%', icon: Icons.local_parking, color: ViolationsPage.red)),
            SizedBox(width: 12),
            Expanded(child: _KpiCard(title: 'BUS LANE VIOLATION', value: '42', sub: '33.9%', icon: Icons.directions_bus, color: ViolationsPage.orange)),
            SizedBox(width: 12),
            Expanded(child: _KpiCard(title: 'BICYCLE LANE VIOLATION', value: '17', sub: '13.7%', icon: Icons.pedal_bike, color: ViolationsPage.green)),
          ],
        ),
        SizedBox(height: 14),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 7,
              child: _ViolationListPanel(
                rows: rows,
                selectedIndex: selectedIndex,
                query: query,
                typeFilter: typeFilter,
                locationFilter: locationFilter,
                statusFilter: statusFilter,
                onQueryChanged: onQueryChanged,
                onTypeChanged: onTypeChanged,
                onLocationChanged: onLocationChanged,
                onStatusChanged: onStatusChanged,
                onReset: onReset,
                onSelected: onSelected,
              ),
            ),
            const SizedBox(width: 14),
            SizedBox(width: 390, child: _ViolationDetailPanel(row: selectedRow)),
          ],
        ),
      ],
    );
  }
}

class _CompactViolations extends StatelessWidget {
  final List<_ViolationRowData> rows;
  final _ViolationRowData selectedRow;
  final int selectedIndex;
  final String query;
  final String typeFilter;
  final String locationFilter;
  final String statusFilter;
  final ValueChanged<String> onQueryChanged;
  final ValueChanged<String> onTypeChanged;
  final ValueChanged<String> onLocationChanged;
  final ValueChanged<String> onStatusChanged;
  final VoidCallback onReset;
  final ValueChanged<int> onSelected;

  const _CompactViolations({
    required this.rows,
    required this.selectedRow,
    required this.selectedIndex,
    required this.query,
    required this.typeFilter,
    required this.locationFilter,
    required this.statusFilter,
    required this.onQueryChanged,
    required this.onTypeChanged,
    required this.onLocationChanged,
    required this.onStatusChanged,
    required this.onReset,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            SizedBox(width: 260, child: _KpiCard(title: 'TOTAL VIOLATIONS', value: '124', sub: '+18% dari kemarin', icon: Icons.assignment_outlined, color: ViolationsPage.purple)),
            SizedBox(width: 260, child: _KpiCard(title: 'ILLEGAL PARKING', value: '65', sub: '52.4%', icon: Icons.local_parking, color: ViolationsPage.red)),
            SizedBox(width: 260, child: _KpiCard(title: 'BUS LANE VIOLATION', value: '42', sub: '33.9%', icon: Icons.directions_bus, color: ViolationsPage.orange)),
            SizedBox(width: 260, child: _KpiCard(title: 'BICYCLE LANE VIOLATION', value: '17', sub: '13.7%', icon: Icons.pedal_bike, color: ViolationsPage.green)),
          ],
        ),
        const SizedBox(height: 14),
        _ViolationListPanel(
          rows: rows,
          selectedIndex: selectedIndex,
          query: query,
          typeFilter: typeFilter,
          locationFilter: locationFilter,
          statusFilter: statusFilter,
          onQueryChanged: onQueryChanged,
          onTypeChanged: onTypeChanged,
          onLocationChanged: onLocationChanged,
          onStatusChanged: onStatusChanged,
          onReset: onReset,
          onSelected: onSelected,
        ),
        const SizedBox(height: 14),
        _ViolationDetailPanel(row: selectedRow),
      ],
    );
  }
}

class _ViolationsSidebar extends StatelessWidget {
  const _ViolationsSidebar();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 218,
      decoration: const BoxDecoration(
        color: ViolationsPage.side,
        border: Border(right: BorderSide(color: ViolationsPage.line)),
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
                      Text('Traffic AI', style: TextStyle(color: ViolationsPage.blue, fontSize: 13, fontWeight: FontWeight.w800)),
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
                _SideItem(icon: Icons.assignment_outlined, label: 'Violations', route: AppRoutes.violations, active: true),
                _SideItem(icon: Icons.location_on_outlined, label: 'Heatmap', route: AppRoutes.heatmap),
                _SideItem(icon: Icons.bar_chart_outlined, label: 'Analytics', route: AppRoutes.analytics),
                _SideItem(icon: Icons.lightbulb_outline, label: 'Recommendations', route: AppRoutes.recommendations),
                _SideItem(icon: Icons.description_outlined, label: 'Executive Summary', route: AppRoutes.executiveSummary),
                SizedBox(height: 20),
                Divider(color: ViolationsPage.line),
                Padding(
                  padding: EdgeInsets.fromLTRB(12, 12, 0, 14),
                  child: Text('MANAGEMENT', style: TextStyle(color: ViolationsPage.muted, fontSize: 11, fontWeight: FontWeight.w800)),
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
              border: Border.all(color: ViolationsPage.line),
            ),
            child: const Row(
              children: [
                Icon(Icons.shield_outlined, color: ViolationsPage.blue, size: 34),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('DISHUB', style: TextStyle(fontWeight: FontWeight.w900)),
                      Text('DKI JAKARTA', style: TextStyle(fontWeight: FontWeight.w700)),
                      Text('Smart City Initiative', style: TextStyle(color: ViolationsPage.muted, fontSize: 11)),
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
        leading: Icon(icon, color: active ? Colors.white : ViolationsPage.muted, size: 20),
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
        color: ViolationsPage.bg,
        border: Border(bottom: BorderSide(color: ViolationsPage.line)),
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
                Text('Violations', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
                SizedBox(height: 6),
                Row(
                  children: [
                    Text('Dashboard', style: TextStyle(color: Colors.white70, fontSize: 13)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Icon(Icons.chevron_right, color: ViolationsPage.muted, size: 15),
                    ),
                    Text('Violations', style: TextStyle(color: Colors.white70, fontSize: 13)),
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
            Container(width: 1, height: 34, color: ViolationsPage.line),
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
                    decoration: BoxDecoration(color: ViolationsPage.red, borderRadius: BorderRadius.circular(8)),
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
                Text('Administrator', style: TextStyle(color: ViolationsPage.muted, fontSize: 12)),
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
      height: 100,
      gradientColor: color,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(title, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w900)),
                const SizedBox(height: 9),
                Text(value, style: TextStyle(color: color, fontSize: 30, fontWeight: FontWeight.w900, height: 0.9)),
                const SizedBox(height: 8),
                Text(sub, style: TextStyle(color: color == ViolationsPage.purple ? Colors.white70 : color, fontSize: 12, fontWeight: FontWeight.w700)),
              ],
            ),
          ),
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(color: color.withValues(alpha: 0.18), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 30),
          ),
        ],
      ),
    );
  }
}

class _ViolationListPanel extends StatelessWidget {
  final List<_ViolationRowData> rows;
  final int selectedIndex;
  final String query;
  final String typeFilter;
  final String locationFilter;
  final String statusFilter;
  final ValueChanged<String> onQueryChanged;
  final ValueChanged<String> onTypeChanged;
  final ValueChanged<String> onLocationChanged;
  final ValueChanged<String> onStatusChanged;
  final VoidCallback onReset;
  final ValueChanged<int> onSelected;

  const _ViolationListPanel({
    required this.rows,
    required this.selectedIndex,
    required this.query,
    required this.typeFilter,
    required this.locationFilter,
    required this.statusFilter,
    required this.onQueryChanged,
    required this.onTypeChanged,
    required this.onLocationChanged,
    required this.onStatusChanged,
    required this.onReset,
    required this.onSelected,
  });

  static const allRows = [
    _ViolationRowData(1, 'B 1234 ABC', 'Car', 'Illegal Parking', 'Pasar Minggu', 'Camera 03', '14:29:30', '21 Mei 2026', '02:15', 'NEW', ViolationsPage.red, Icons.directions_car),
    _ViolationRowData(2, 'B 5678 DEF', 'Bus', 'Bus Lane Violation', 'Dukuh Atas', 'Camera 01', '14:28:10', '21 Mei 2026', '01:45', 'NEW', ViolationsPage.orange, Icons.directions_bus),
    _ViolationRowData(3, 'B 9876 GHI', 'Motorcycle', 'Bicycle Lane Violation', 'Blok M', 'Camera 02', '14:27:05', '21 Mei 2026', '00:40', 'NEW', ViolationsPage.green, Icons.two_wheeler),
    _ViolationRowData(4, 'B 2468 JKL', 'Car', 'Illegal Parking', 'Tanah Abang', 'Camera 04', '14:26:15', '21 Mei 2026', '03:20', 'REVIEW', ViolationsPage.orange, Icons.directions_car),
    _ViolationRowData(5, 'B 1357 MNO', 'Bus', 'Bus Lane Violation', 'Kota Tua', 'Camera 05', '14:25:50', '21 Mei 2026', '00:55', 'REVIEW', ViolationsPage.orange, Icons.directions_bus),
    _ViolationRowData(6, 'B 8642 PQR', 'Motorcycle', 'Bicycle Lane Violation', 'Pasar Minggu', 'Camera 03', '14:24:38', '21 Mei 2026', '00:35', 'VERIFIED', ViolationsPage.green, Icons.two_wheeler),
    _ViolationRowData(7, 'B 4321 STU', 'Car', 'Illegal Parking', 'Dukuh Atas', 'Camera 01', '14:23:22', '21 Mei 2026', '02:05', 'VERIFIED', ViolationsPage.green, Icons.directions_car),
    _ViolationRowData(8, 'B 6789 VWX', 'Motorcycle', 'Bicycle Lane Violation', 'Blok M', 'Camera 02', '14:22:10', '21 Mei 2026', '00:30', 'CLOSED', Color(0xFF8D99A6), Icons.two_wheeler),
  ];

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 910,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(18, 18, 18, 12),
            child: Text('Violation List', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                const SizedBox(width: 232, child: _FilterBox(icon: Icons.calendar_today_outlined, label: '21/05/2026 - 21/05/2026', trailing: Icons.event)),
                SizedBox(width: 190, child: _MenuFilterBox(value: typeFilter, values: const ['All Violation Types', 'Illegal Parking', 'Bus Lane Violation', 'Bicycle Lane Violation'], onChanged: onTypeChanged)),
                SizedBox(width: 150, child: _MenuFilterBox(value: locationFilter, values: const ['All Locations', 'Pasar Minggu', 'Dukuh Atas', 'Blok M', 'Tanah Abang', 'Kota Tua'], onChanged: onLocationChanged)),
                SizedBox(width: 128, child: _MenuFilterBox(value: statusFilter, values: const ['All Status', 'NEW', 'REVIEW', 'VERIFIED', 'CLOSED'], onChanged: onStatusChanged)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              children: [
                Expanded(child: _SearchBox(query: query, onChanged: onQueryChanged)),
                const SizedBox(width: 10),
                const _PrimaryButton(icon: Icons.filter_alt_outlined, label: 'Filter'),
                const SizedBox(width: 10),
                _ResetButton(onTap: onReset),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Container(
            height: 54,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: ViolationsPage.line), bottom: BorderSide(color: ViolationsPage.line)),
              color: Color(0xFF0A1725),
            ),
            child: const _TableHeader(),
          ),
          Expanded(
            child: ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              itemCount: rows.length,
              separatorBuilder: (_, separatorIndex) => Divider(height: 1, color: Colors.white.withValues(alpha: 0.07)),
              itemBuilder: (context, index) => _ViolationTableRow(
                data: rows[index],
                selected: index == selectedIndex,
                onTap: () => onSelected(index),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 8, 18, 18),
            child: Row(
              children: [
                Text('Showing ${rows.isEmpty ? 0 : 1} to ${rows.length} of 124 violations', style: const TextStyle(color: Colors.white70, fontSize: 12)),
                const Spacer(),
                const _PageButton(icon: Icons.chevron_left),
                const _PageNumber(label: '1', selected: true),
                const _PageNumber(label: '2'),
                const _PageNumber(label: '3'),
                const _PageNumber(label: '4'),
                const _PageNumber(label: '...'),
                const _PageNumber(label: '16'),
                const _PageButton(icon: Icons.chevron_right),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ViolationDetailPanel extends StatelessWidget {
  final _ViolationRowData row;

  const _ViolationDetailPanel({required this.row});

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 910,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Expanded(child: Text('Violation Detail', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900))),
              Icon(Icons.close, color: Colors.white70, size: 20),
            ],
          ),
          const SizedBox(height: 18),
          AspectRatio(
            aspectRatio: 16 / 10,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CustomPaint(painter: _EvidencePainter(seed: row.no)),
                  Positioned(left: 12, top: 10, child: _BlackLabel('21-05-2026  ${row.time}')),
                  Positioned(right: 10, bottom: 10, child: _BlackLabel('${row.camera}  >  ${row.location}')),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: const [
              Expanded(child: _EvidenceThumb(label: 'Full Frame', seed: 1)),
              SizedBox(width: 10),
              Expanded(child: _EvidenceThumb(label: 'Vehicle Crop', seed: 2)),
              SizedBox(width: 10),
              Expanded(child: _EvidenceThumb(label: 'Plate Crop', seed: 3, plate: true)),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            height: 32,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: row.color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(5),
              border: Border.all(color: row.color.withValues(alpha: 0.45)),
            ),
            child: Row(
              children: [
                Container(width: 10, height: 5, decoration: BoxDecoration(color: row.color, borderRadius: BorderRadius.circular(4))),
                const SizedBox(width: 7),
                Expanded(child: Text(row.violation, style: const TextStyle(fontWeight: FontWeight.w900))),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                  decoration: BoxDecoration(color: row.color.withValues(alpha: 0.18), borderRadius: BorderRadius.circular(5)),
                  child: Text(row.status, style: TextStyle(color: row.color, fontWeight: FontWeight.w900, fontSize: 11)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _DetailInfo(label: 'Plate Number', value: row.plate),
          _DetailInfo(label: 'Vehicle Type', value: row.vehicle),
          _DetailInfo(label: 'Location', value: row.location),
          _DetailInfo(label: 'Camera', value: row.camera),
          _DetailInfo(label: 'Start Time', value: '${row.date} 14:27:15'),
          _DetailInfo(label: 'End Time', value: '${row.date} ${row.time}'),
          _DetailInfo(label: 'Duration', value: row.duration),
          const _DetailInfo(label: 'Confidence Score', value: '92%'),
          _DetailInfo(label: 'Zone', value: row.violation == 'Illegal Parking' ? 'No Parking Zone - PMG 01' : '${row.violation} Zone'),
          const SizedBox(height: 6),
          Row(
            children: [
              const SizedBox(width: 116, child: Text('Status', style: TextStyle(color: ViolationsPage.muted, fontSize: 12))),
              Expanded(child: _MiniSelect(label: row.status)),
            ],
          ),
          const SizedBox(height: 16),
          const Text('Notes', style: TextStyle(color: ViolationsPage.muted, fontSize: 12)),
          const SizedBox(height: 8),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.04),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: ViolationsPage.line),
              ),
              child: const Text('Add notes...', style: TextStyle(color: ViolationsPage.muted, fontSize: 12)),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _ActionButton(
                  label: 'Verify Violation',
                  icon: Icons.check,
                  color: const Color(0xFF2E5BFF),
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${row.plate} verified'))),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ActionButton(
                  label: 'Ignore / Close',
                  icon: Icons.close,
                  color: ViolationsPage.red,
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${row.plate} closed'))),
                ),
              ),
            ],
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

  const _Panel({required this.child, this.height, this.padding = const EdgeInsets.all(16), this.gradientColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: ViolationsPage.line),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            ViolationsPage.panel2,
            ViolationsPage.panel,
            if (gradientColor != null) gradientColor!.withValues(alpha: 0.13) else ViolationsPage.panel,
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

class _FilterBox extends StatelessWidget {
  final IconData? icon;
  final String label;
  final IconData? trailing;

  const _FilterBox({this.icon, required this.label, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.04), borderRadius: BorderRadius.circular(6), border: Border.all(color: ViolationsPage.line)),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, color: Colors.white70, size: 17),
            const SizedBox(width: 9),
          ],
          Expanded(child: Text(label, style: const TextStyle(fontSize: 12))),
          if (trailing != null) Icon(trailing, color: Colors.white70, size: 16),
        ],
      ),
    );
  }
}

class _MenuFilterBox extends StatelessWidget {
  final String value;
  final List<String> values;
  final ValueChanged<String> onChanged;

  const _MenuFilterBox({required this.value, required this.values, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.04), borderRadius: BorderRadius.circular(6), border: Border.all(color: ViolationsPage.line)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          dropdownColor: ViolationsPage.panel2,
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white70, size: 16),
          style: const TextStyle(color: Colors.white, fontSize: 12),
          items: values.map((item) => DropdownMenuItem(value: item, child: Text(item, overflow: TextOverflow.ellipsis))).toList(),
          onChanged: (next) {
            if (next != null) onChanged(next);
          },
        ),
      ),
    );
  }
}

class _SearchBox extends StatefulWidget {
  final String query;
  final ValueChanged<String> onChanged;

  const _SearchBox({required this.query, required this.onChanged});

  @override
  State<_SearchBox> createState() => _SearchBoxState();
}

class _SearchBoxState extends State<_SearchBox> {
  late final TextEditingController controller;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: widget.query);
  }

  @override
  void didUpdateWidget(covariant _SearchBox oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.query != controller.text) {
      controller
        ..text = widget.query
        ..selection = TextSelection.collapsed(offset: widget.query.length);
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.04), borderRadius: BorderRadius.circular(6), border: Border.all(color: ViolationsPage.line)),
      child: TextField(
        controller: controller,
        onChanged: widget.onChanged,
        style: const TextStyle(fontSize: 12),
        decoration: const InputDecoration(
          isDense: true,
          border: InputBorder.none,
          prefixIcon: Icon(Icons.search, color: Colors.white70, size: 18),
          hintText: 'Search plate number...',
          hintStyle: TextStyle(color: ViolationsPage.muted, fontSize: 12),
          contentPadding: EdgeInsets.symmetric(vertical: 10),
        ),
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const _PrimaryButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF365DFF), Color(0xFF294BFF)]),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Icon(icon, size: 17),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }
}

class _ResetButton extends StatelessWidget {
  final VoidCallback onTap;

  const _ResetButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        height: 38,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.04), borderRadius: BorderRadius.circular(6), border: Border.all(color: ViolationsPage.line)),
        child: const Row(
          children: [
            Icon(Icons.restart_alt, color: ViolationsPage.blue, size: 17),
            SizedBox(width: 8),
            Text('Reset', style: TextStyle(fontWeight: FontWeight.w800)),
          ],
        ),
      ),
    );
  }
}

class _TableHeader extends StatelessWidget {
  const _TableHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        SizedBox(width: 42, child: Text('No', style: _headerStyle)),
        SizedBox(width: 102, child: Text('Plate Number', style: _headerStyle)),
        SizedBox(width: 96, child: Text('Vehicle Type', style: _headerStyle)),
        Expanded(flex: 2, child: Text('Violation Type', style: _headerStyle)),
        Expanded(flex: 2, child: Text('Location', style: _headerStyle)),
        SizedBox(width: 90, child: Text('Time', style: _headerStyle)),
        SizedBox(width: 80, child: Text('Duration', style: _headerStyle)),
        SizedBox(width: 84, child: Text('Status', style: _headerStyle)),
        SizedBox(width: 50, child: Text('Action', style: _headerStyle)),
      ],
    );
  }
}

const _headerStyle = TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w800);

class _ViolationRowData {
  final int no;
  final String plate;
  final String vehicle;
  final String violation;
  final String location;
  final String camera;
  final String time;
  final String date;
  final String duration;
  final String status;
  final Color color;
  final IconData icon;

  const _ViolationRowData(this.no, this.plate, this.vehicle, this.violation, this.location, this.camera, this.time, this.date, this.duration, this.status, this.color, this.icon);
}

class _ViolationTableRow extends StatelessWidget {
  final _ViolationRowData data;
  final bool selected;
  final VoidCallback onTap;

  const _ViolationTableRow({required this.data, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final statusColor = switch (data.status) {
      'NEW' => ViolationsPage.red,
      'REVIEW' => ViolationsPage.orange,
      'VERIFIED' => ViolationsPage.green,
      _ => Colors.blueGrey,
    };

    return InkWell(
      onTap: onTap,
      child: Container(
        height: 74,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        color: selected ? ViolationsPage.blue.withValues(alpha: 0.06) : null,
        child: Row(
          children: [
          SizedBox(width: 42, child: Text('${data.no}', style: const TextStyle(fontSize: 12))),
          SizedBox(width: 102, child: Text(data.plate, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800))),
          SizedBox(
            width: 96,
            child: Row(
              children: [
                Icon(data.icon, color: data.vehicle == 'Bus' ? ViolationsPage.orange : ViolationsPage.blue, size: 17),
                const SizedBox(width: 6),
                Flexible(child: Text(data.vehicle, style: TextStyle(color: data.vehicle == 'Bus' ? ViolationsPage.orange : Colors.white70, fontSize: 12))),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Align(
              alignment: Alignment.centerLeft,
              child: _ViolationChip(label: data.violation, color: data.color),
            ),
          ),
          Expanded(
            flex: 2,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data.location, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text(data.camera, style: const TextStyle(color: ViolationsPage.muted, fontSize: 12)),
              ],
            ),
          ),
          SizedBox(
            width: 90,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data.time, style: const TextStyle(fontSize: 12)),
                const SizedBox(height: 4),
                Text(data.date, style: const TextStyle(color: ViolationsPage.muted, fontSize: 12)),
              ],
            ),
          ),
          SizedBox(width: 80, child: Text(data.duration, style: const TextStyle(color: ViolationsPage.orange, fontSize: 12, fontWeight: FontWeight.w900))),
          SizedBox(
            width: 84,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(color: statusColor.withValues(alpha: 0.14), borderRadius: BorderRadius.circular(5), border: Border.all(color: statusColor.withValues(alpha: 0.45))),
                child: Text(data.status, style: TextStyle(color: statusColor, fontSize: 11, fontWeight: FontWeight.w900)),
              ),
            ),
          ),
          SizedBox(
            width: 50,
            child: Align(
              alignment: Alignment.centerRight,
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(color: ViolationsPage.blue.withValues(alpha: 0.10), borderRadius: BorderRadius.circular(5), border: Border.all(color: ViolationsPage.blue.withValues(alpha: 0.45))),
                child: const Icon(Icons.remove_red_eye_outlined, color: ViolationsPage.blue, size: 17),
              ),
            ),
          ),
          ],
        ),
      ),
    );
  }
}

class _ViolationChip extends StatelessWidget {
  final String label;
  final Color color;

  const _ViolationChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(5), border: Border.all(color: color.withValues(alpha: 0.38))),
      child: Text(label, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w900)),
    );
  }
}

class _PageButton extends StatelessWidget {
  final IconData icon;

  const _PageButton({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      margin: const EdgeInsets.only(left: 7),
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.04), borderRadius: BorderRadius.circular(6), border: Border.all(color: ViolationsPage.line)),
      child: Icon(icon, size: 18),
    );
  }
}

class _PageNumber extends StatelessWidget {
  final String label;
  final bool selected;

  const _PageNumber({required this.label, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      margin: const EdgeInsets.only(left: 7),
      decoration: BoxDecoration(
        color: selected ? ViolationsPage.blue.withValues(alpha: 0.16) : Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: selected ? ViolationsPage.blue.withValues(alpha: 0.48) : ViolationsPage.line),
      ),
      child: Center(child: Text(label, style: TextStyle(color: selected ? Colors.white : Colors.white70, fontSize: 12))),
    );
  }
}

class _BlackLabel extends StatelessWidget {
  final String text;

  const _BlackLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      color: Colors.black.withValues(alpha: 0.70),
      child: Text(text, style: const TextStyle(fontSize: 12, fontFamily: 'monospace')),
    );
  }
}

class _EvidenceThumb extends StatelessWidget {
  final String label;
  final int seed;
  final bool plate;

  const _EvidenceThumb({required this.label, required this.seed, this.plate = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 1.5,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: CustomPaint(painter: plate ? _PlatePainter() : _EvidencePainter(seed: seed)),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: ViolationsPage.muted, fontSize: 11)),
      ],
    );
  }
}

class _DetailInfo extends StatelessWidget {
  final String label;
  final String value;

  const _DetailInfo({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Row(
        children: [
          SizedBox(width: 116, child: Text(label, style: const TextStyle(color: ViolationsPage.muted, fontSize: 12))),
          Expanded(child: Text(value, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12))),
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
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(5), border: Border.all(color: ViolationsPage.line)),
      child: Row(
        children: [
          Expanded(child: Text(label, style: const TextStyle(fontSize: 12))),
          const Icon(Icons.keyboard_arrow_down, size: 17, color: Colors.white70),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({required this.label, required this.icon, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        height: 44,
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [color.withValues(alpha: 0.95), color.withValues(alpha: 0.68)]),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: color.withValues(alpha: 0.75)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 18),
            const SizedBox(width: 8),
            Flexible(child: Text(label, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w900))),
          ],
        ),
      ),
    );
  }
}

class _EvidencePainter extends CustomPainter {
  final int seed;

  const _EvidencePainter({required this.seed});

  @override
  void paint(Canvas canvas, Size size) {
    final rng = math.Random(seed);
    canvas.drawRect(Offset.zero & size, Paint()..shader = const LinearGradient(colors: [Color(0xFF344C58), Color(0xFF6E7A68), Color(0xFF263039)]).createShader(Offset.zero & size));
    for (var i = 0; i < 12; i++) {
      canvas.drawCircle(Offset(i * size.width / 11, 24 + (i % 3) * 11), 24, Paint()..color = const Color(0xFF1D4E34));
    }
    final road = Path()
      ..moveTo(size.width * 0.36, 0)
      ..lineTo(size.width * 0.74, size.height)
      ..lineTo(size.width * 0.08, size.height)
      ..lineTo(size.width * 0.48, 0)
      ..close();
    canvas.drawPath(road, Paint()..color = const Color(0xFF333A42));
    final lane = Paint()
      ..color = Colors.white.withValues(alpha: 0.58)
      ..strokeWidth = 1.5;
    for (final pair in [(0.28, 0.16), (0.48, 0.40), (0.68, 0.72)]) {
      canvas.drawLine(Offset(size.width * pair.$1, 0), Offset(size.width * pair.$2, size.height), lane);
    }
    _drawCar(canvas, Offset(size.width * (0.50 + rng.nextDouble() * 0.10), size.height * 0.54), size.width * 0.34, Colors.white);
    _drawMotor(canvas, Offset(size.width * 0.18, size.height * 0.58), size.width * 0.16);
    canvas.drawRect(Offset.zero & size, Paint()..color = Colors.black.withValues(alpha: 0.05));
  }

  void _drawCar(Canvas canvas, Offset center, double width, Color color) {
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: center, width: width, height: width * 0.62), const Radius.circular(10)), Paint()..color = color);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: center.translate(0, -width * 0.07), width: width * 0.55, height: width * 0.23), const Radius.circular(7)), Paint()..color = const Color(0xFF9AA3A2));
    canvas.drawCircle(center.translate(-width * 0.32, width * 0.25), width * 0.06, Paint()..color = Colors.black);
    canvas.drawCircle(center.translate(width * 0.32, width * 0.25), width * 0.06, Paint()..color = Colors.black);
  }

  void _drawMotor(Canvas canvas, Offset center, double width) {
    canvas.drawCircle(center.translate(-width * 0.28, width * 0.22), width * 0.15, Paint()..color = Colors.black87);
    canvas.drawCircle(center.translate(width * 0.30, width * 0.20), width * 0.15, Paint()..color = Colors.black87);
    final frame = Paint()
      ..color = const Color(0xFF1D252C)
      ..strokeWidth = width * 0.13
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(center.translate(-width * 0.18, width * 0.08), center.translate(width * 0.20, -width * 0.10), frame);
  }

  @override
  bool shouldRepaint(covariant _EvidencePainter oldDelegate) => false;
}

class _PlatePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = const Color(0xFF20262D));
    final plate = RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(size.width / 2, size.height / 2), width: size.width * 0.76, height: size.height * 0.34), const Radius.circular(5));
    canvas.drawRRect(plate, Paint()..color = Colors.black);
    final textPainter = TextPainter(
      text: const TextSpan(text: 'B 1234 ABC', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w900, letterSpacing: 1.2)),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: size.width);
    textPainter.paint(canvas, Offset((size.width - textPainter.width) / 2, (size.height - textPainter.height) / 2));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
