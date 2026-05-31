import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_dashboard/core/config/api_config.dart';
import 'package:flutter_dashboard/core/config/cctv_camera_config.dart';
import 'package:flutter_dashboard/routes/app_routes.dart';
import 'package:http/http.dart' as http;
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';

class LiveMonitoringPage extends StatefulWidget {
  const LiveMonitoringPage({super.key});

  static const aiDetectUrl = '${ApiConfig.aiServiceBaseUrl}/api/ai/detect';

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
  static const purple = Color(0xFF6D5CFF);

  @override
  State<LiveMonitoringPage> createState() => _LiveMonitoringPageState();
}

class _LiveMonitoringPageState extends State<LiveMonitoringPage> {
  CctvCameraConfig _selectedCamera = CctvCameras.primary;

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 1180;

    return Scaffold(
      backgroundColor: LiveMonitoringPage.bg,
      body: Row(
        children: [
          if (!compact) const _LiveSidebar(),
          Expanded(
            child: Column(
              children: [
                _TopBar(compact: compact),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: compact
                        ? _CompactContent(
                            selectedCamera: _selectedCamera,
                            onCameraChanged: _changeCamera,
                          )
                        : _WideContent(
                            selectedCamera: _selectedCamera,
                            onCameraChanged: _changeCamera,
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

  void _changeCamera(CctvCameraConfig camera) {
    if (_selectedCamera.id == camera.id) return;
    setState(() => _selectedCamera = camera);
  }
}

class _WideContent extends StatelessWidget {
  final CctvCameraConfig selectedCamera;
  final ValueChanged<CctvCameraConfig> onCameraChanged;

  const _WideContent({
    required this.selectedCamera,
    required this.onCameraChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 9,
              child: _MainCameraPanel(
                key: ValueKey(selectedCamera.id),
                camera: selectedCamera,
              ),
            ),
            const SizedBox(width: 16),
            const SizedBox(width: 340, child: _RightColumn()),
          ],
        ),
        const SizedBox(height: 14),
        const _DetectionStatusBar(),
        const SizedBox(height: 14),
        _CameraStrip(
          selectedCamera: selectedCamera,
          onCameraChanged: onCameraChanged,
        ),
      ],
    );
  }
}

class _CompactContent extends StatelessWidget {
  final CctvCameraConfig selectedCamera;
  final ValueChanged<CctvCameraConfig> onCameraChanged;

  const _CompactContent({
    required this.selectedCamera,
    required this.onCameraChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _MainCameraPanel(
          key: ValueKey(selectedCamera.id),
          camera: selectedCamera,
        ),
        const SizedBox(height: 14),
        const _DetectionStatusBar(),
        const SizedBox(height: 14),
        const _RightColumn(),
        const SizedBox(height: 14),
        _CameraStrip(
          selectedCamera: selectedCamera,
          onCameraChanged: onCameraChanged,
        ),
      ],
    );
  }
}

class _LiveSidebar extends StatelessWidget {
  const _LiveSidebar();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 238,
      decoration: const BoxDecoration(
        color: LiveMonitoringPage.side,
        border: Border(right: BorderSide(color: LiveMonitoringPage.line)),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 26, 18, 28),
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
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        'Traffic AI',
                        style: TextStyle(
                          color: LiveMonitoringPage.blue,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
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
                ),
                _SideItem(
                  icon: Icons.videocam_outlined,
                  label: 'Live Monitoring',
                  route: AppRoutes.liveMonitoring,
                  active: true,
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
                SizedBox(height: 20),
                Divider(color: LiveMonitoringPage.line),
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
              border: Border.all(color: LiveMonitoringPage.line),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.shield_outlined,
                  color: LiveMonitoringPage.blue,
                  size: 34,
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'DISHUB',
                        style: TextStyle(fontWeight: FontWeight.w900),
                      ),
                      Text(
                        'DKI JAKARTA',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        'Smart City Initiative',
                        style: TextStyle(
                          color: LiveMonitoringPage.muted,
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
                colors: [Color(0xFF365DFF), Color(0xFF294BFF)],
              )
            : null,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        dense: true,
        minLeadingWidth: 24,
        leading: Icon(
          icon,
          color: active ? Colors.white : LiveMonitoringPage.muted,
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
      height: 82,
      padding: EdgeInsets.symmetric(horizontal: compact ? 16 : 34),
      decoration: const BoxDecoration(
        color: LiveMonitoringPage.bg,
        border: Border(bottom: BorderSide(color: LiveMonitoringPage.line)),
      ),
      child: Row(
        children: [
          if (compact) const Icon(Icons.menu) else const SizedBox.shrink(),
          if (compact) const SizedBox(width: 14),
          const Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Live Monitoring',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                ),
                SizedBox(height: 7),
                Row(
                  children: [
                    Text(
                      'Dashboard',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Icon(
                        Icons.chevron_right,
                        color: LiveMonitoringPage.muted,
                        size: 15,
                      ),
                    ),
                    Text(
                      'Live Monitoring',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (!compact) ...[
            const Icon(
              Icons.calendar_today_outlined,
              color: LiveMonitoringPage.muted,
              size: 20,
            ),
            const SizedBox(width: 14),
            const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '21 Mei 2026',
                  style: TextStyle(
                    color: LiveMonitoringPage.muted,
                    fontSize: 12,
                  ),
                ),
                Text(
                  '14:30:45',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
                ),
              ],
            ),
            const SizedBox(width: 28),
            Container(width: 1, height: 36, color: LiveMonitoringPage.line),
            const SizedBox(width: 22),
            Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.notifications_none, size: 24),
                Positioned(
                  right: -7,
                  top: -8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: LiveMonitoringPage.red,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      '12',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 26),
            const CircleAvatar(
              radius: 17,
              backgroundColor: Colors.white70,
              child: Icon(Icons.person, color: Colors.black54, size: 18),
            ),
            const SizedBox(width: 10),
            const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Admin Dishub',
                  style: TextStyle(fontWeight: FontWeight.w900),
                ),
                Text(
                  'Administrator',
                  style: TextStyle(
                    color: LiveMonitoringPage.muted,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 30),
            const Icon(Icons.fullscreen, color: LiveMonitoringPage.muted),
          ],
        ],
      ),
    );
  }
}

class _MainCameraPanel extends StatefulWidget {
  final CctvCameraConfig camera;

  const _MainCameraPanel({super.key, required this.camera});

  @override
  State<_MainCameraPanel> createState() => _MainCameraPanelState();
}

class _MainCameraPanelState extends State<_MainCameraPanel> {
  late final Player _player;
  late final VideoController _controller;
  late final StreamSubscription<String> _errorSubscription;
  late final StreamSubscription<bool> _playingSubscription;
  Timer? _detectionTimer;
  List<_AiDetection> _detections = _AiDetection.fallback();
  int _frameWidth = 1280;
  int _frameHeight = 720;
  bool _isConnecting = true;
  bool _videoError = false;
  bool _aiOnline = false;
  bool _aiSampleMode = true;
  bool _pollingDetection = false;

  @override
  void initState() {
    super.initState();
    _openCamera();
    _pollDetections();
    _detectionTimer = Timer.periodic(
      const Duration(milliseconds: 250),
      (_) => _pollDetections(),
    );
  }

  @override
  void didUpdateWidget(covariant _MainCameraPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.camera.id != widget.camera.id) {
      setState(() {
        _detections = const [];
        _frameWidth = 1280;
        _frameHeight = 720;
        _isConnecting = true;
        _videoError = false;
        _aiOnline = false;
        _aiSampleMode = true;
      });
      _player.open(Media(widget.camera.hlsUrl), play: true);
      _pollDetections();
    }
  }

  void _openCamera() {
    _player = Player();
    _controller = VideoController(_player);
    _errorSubscription = _player.stream.error.listen((_) {
      if (!mounted) return;
      setState(() {
        _videoError = true;
        _isConnecting = false;
      });
    });
    _playingSubscription = _player.stream.playing.listen((playing) {
      if (!mounted || !playing) return;
      setState(() => _isConnecting = false);
    });
    _player.setVolume(0);
    _player.open(Media(widget.camera.hlsUrl), play: true);
  }

  @override
  void dispose() {
    _detectionTimer?.cancel();
    _errorSubscription.cancel();
    _playingSubscription.cancel();
    _player.dispose();
    super.dispose();
  }

  Future<void> _pollDetections() async {
    if (_pollingDetection) return;
    _pollingDetection = true;
    try {
      final response = await http
          .post(
            Uri.parse(LiveMonitoringPage.aiDetectUrl),
            headers: const {'Content-Type': 'application/json'},
            body: jsonEncode({
              'camera_id': widget.camera.id,
              'stream_url': widget.camera.hlsUrl,
              'frame_width': _frameWidth,
              'frame_height': _frameHeight,
              'sample_mode': false,
            }),
          )
          .timeout(const Duration(milliseconds: 1500));

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw StateError('AI service status ${response.statusCode}');
      }

      final payload = jsonDecode(response.body) as Map<String, dynamic>;
      final rawDetections =
          (payload['detections'] as List<dynamic>? ?? const []);
      final detections = rawDetections
          .whereType<Map<String, dynamic>>()
          .map(_AiDetection.fromJson)
          .where((detection) => detection != null)
          .cast<_AiDetection>()
          .toList();

      if (!mounted) return;
      setState(() {
        _detections = detections.isEmpty
            ? _detections
            : _mergeDetections(_detections, detections);
        _frameWidth = (payload['frame_width'] as num?)?.round() ?? _frameWidth;
        _frameHeight =
            (payload['frame_height'] as num?)?.round() ?? _frameHeight;
        _aiOnline = true;
        _aiSampleMode = payload['sample_mode'] == true;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _aiOnline = false;
        _aiSampleMode = true;
      });
    } finally {
      _pollingDetection = false;
    }
  }

  List<_AiDetection> _mergeDetections(
    List<_AiDetection> previous,
    List<_AiDetection> next,
  ) {
    if (previous.isEmpty) return next;
    final previousById = {
      for (final detection in previous) detection.id: detection,
    };
    return next.map((detection) {
      final old = previousById[detection.id];
      if (old == null) return detection;
      return detection.copyWith(previousBox: old.box);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 642,
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 12, 14, 10),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    widget.camera.displayName,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const SizedBox(width: 18),
                const _LiveBadge(),
                const SizedBox(width: 22),
                const Text(
                  'HLS Stream',
                  style: TextStyle(
                    color: LiveMonitoringPage.muted,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(width: 16),
                Container(width: 1, height: 18, color: LiveMonitoringPage.line),
                const SizedBox(width: 16),
                Text(
                  _aiOnline && !_aiSampleMode
                      ? 'AI: Python YOLO Realtime'
                      : 'AI: Demo fallback',
                  style: TextStyle(
                    color: _aiOnline && !_aiSampleMode
                        ? LiveMonitoringPage.green
                        : LiveMonitoringPage.orange,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Spacer(),
                _ToolbarButton(
                  icon: Icons.camera_alt_outlined,
                  label: 'Snapshot',
                ),
                const SizedBox(width: 10),
                _ToolbarButton(
                  icon: Icons.fiber_manual_record_outlined,
                  label: 'Record',
                ),
                const SizedBox(width: 10),
                const _IconFrame(icon: Icons.fullscreen),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(2, 0, 2, 2),
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(8),
                  bottomRight: Radius.circular(8),
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    _LiveVideoSurface(
                      controller: _controller,
                      isConnecting: _isConnecting,
                      hasError: _videoError,
                    ),
                    Container(color: Colors.black.withValues(alpha: 0.16)),
                    Positioned(
                      left: 18,
                      bottom: 16,
                      child: _StreamSourceBadge(camera: widget.camera),
                    ),
                    const Positioned(left: 24, top: 18, child: _Timestamp()),
                    _DetectionOverlay(
                      detections: _detections,
                      frameWidth: _frameWidth,
                      frameHeight: _frameHeight,
                      sampleMode: _aiSampleMode,
                    ),
                    if (_detections.isNotEmpty)
                      Positioned(
                        right: 18,
                        top: 114,
                        child: _SelectedObjectCard(
                          detection: _detections.firstWhere(
                            (detection) => detection.isViolation,
                            orElse: () => _detections.first,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RightColumn extends StatelessWidget {
  const _RightColumn();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        _LiveViolationsPanel(),
        SizedBox(height: 14),
        _CameraControlPanel(),
      ],
    );
  }
}

class _LiveViolationsPanel extends StatelessWidget {
  const _LiveViolationsPanel();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 310,
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          const _PanelHeader(title: 'Live Violations (3)', action: 'View All'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 10),
              children: const [
                _ViolationAlert(
                  plate: 'B 1234 ABC',
                  type: 'ILLEGAL PARKING',
                  location: 'Pasar Minggu',
                  duration: '01:35',
                  color: LiveMonitoringPage.red,
                  seed: 0,
                ),
                _ViolationAlert(
                  plate: 'B 5678 DEF',
                  type: 'BUS LANE',
                  location: 'Dukuh Atas',
                  duration: '00:28',
                  color: LiveMonitoringPage.orange,
                  seed: 1,
                ),
                _ViolationAlert(
                  plate: 'B 9876 GHI',
                  type: 'BICYCLE LANE',
                  location: 'Blok M',
                  duration: '00:15',
                  color: LiveMonitoringPage.green,
                  seed: 2,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CameraControlPanel extends StatelessWidget {
  const _CameraControlPanel();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 318,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Camera Control',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 14),
          Row(
            children: const [
              _ControlButton(icon: Icons.keyboard_double_arrow_left),
              SizedBox(width: 14),
              _ControlButton(icon: Icons.keyboard_arrow_up),
              SizedBox(width: 14),
              _ControlButton(icon: Icons.keyboard_double_arrow_right),
              SizedBox(width: 14),
              _ControlButton(icon: Icons.add),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: const [
              _ControlButton(icon: Icons.keyboard_arrow_left),
              SizedBox(width: 14),
              _ControlButton(icon: Icons.keyboard_arrow_down),
              SizedBox(width: 14),
              _ControlButton(icon: Icons.keyboard_arrow_right),
              SizedBox(width: 14),
              _ControlButton(icon: Icons.remove),
            ],
          ),
          const SizedBox(height: 14),
          const Text(
            'Preset',
            style: TextStyle(color: LiveMonitoringPage.muted, fontSize: 12),
          ),
          const SizedBox(height: 6),
          const _SelectField(label: '-- Pilih Preset --'),
          const SizedBox(height: 12),
          const Text(
            'Stream Quality',
            style: TextStyle(color: LiveMonitoringPage.muted, fontSize: 12),
          ),
          const SizedBox(height: 6),
          const _SelectField(label: 'HD (1080p)'),
        ],
      ),
    );
  }
}

class _DetectionStatusBar extends StatelessWidget {
  const _DetectionStatusBar();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 42,
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Row(
        children: [
          const Icon(Icons.directions_car_outlined, size: 20),
          const SizedBox(width: 12),
          const Text(
            'Detection Status:',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
            decoration: BoxDecoration(
              color: LiveMonitoringPage.green.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Text(
              'ON',
              style: TextStyle(
                color: LiveMonitoringPage.green,
                fontSize: 12,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          const SizedBox(width: 18),
          const Text(
            'Camera 1 linked to AI service',
            style: TextStyle(color: LiveMonitoringPage.muted, fontSize: 12),
          ),
          const Spacer(),
          const _StatusMetric(label: 'Vehicles:', value: '18'),
          const _StatusMetric(label: 'Cars:', value: '7'),
          const _StatusMetric(label: 'Motorcycles:', value: '9'),
          const _StatusMetric(label: 'Buses:', value: '1'),
          const _StatusMetric(label: 'Trucks:', value: '1'),
        ],
      ),
    );
  }
}

class _CameraStrip extends StatelessWidget {
  final CctvCameraConfig selectedCamera;
  final ValueChanged<CctvCameraConfig> onCameraChanged;

  const _CameraStrip({
    required this.selectedCamera,
    required this.onCameraChanged,
  });

  @override
  Widget build(BuildContext context) {
    return _Panel(
      height: 206,
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 14),
      child: Column(
        children: [
          Row(
            children: const [
              Text(
                'All Cameras',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
              ),
              Spacer(),
              Icon(
                Icons.location_on_outlined,
                color: LiveMonitoringPage.blue,
                size: 20,
              ),
              SizedBox(width: 8),
              Text(
                'Show on Map',
                style: TextStyle(
                  color: LiveMonitoringPage.blue,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Row(
              children: [
                const Icon(Icons.chevron_left, color: Colors.white70),
                const SizedBox(width: 10),
                for (var i = 0; i < CctvCameras.all.length; i++) ...[
                  Expanded(
                    child: _CameraCard(
                      camera: CctvCameras.all[i],
                      selected: selectedCamera.id == CctvCameras.all[i].id,
                      seed: i,
                      onTap: () => onCameraChanged(CctvCameras.all[i]),
                    ),
                  ),
                  if (i != CctvCameras.all.length - 1)
                    const SizedBox(width: 10),
                ],
                const SizedBox(width: 10),
                Container(
                  width: 38,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: LiveMonitoringPage.line),
                  ),
                  child: const Icon(Icons.chevron_right, color: Colors.white70),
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

  const _Panel({
    required this.child,
    this.height,
    this.padding = const EdgeInsets.all(16),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: LiveMonitoringPage.line),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [LiveMonitoringPage.panel2, LiveMonitoringPage.panel],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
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

  const _PanelHeader({required this.title, this.action});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            if (action != null)
              Text(
                action!,
                style: const TextStyle(
                  color: LiveMonitoringPage.blue,
                  fontSize: 13,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _LiveBadge extends StatelessWidget {
  const _LiveBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30,
      padding: const EdgeInsets.symmetric(horizontal: 11),
      decoration: BoxDecoration(
        color: const Color(0xFF0F2532),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: LiveMonitoringPage.line),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, color: LiveMonitoringPage.green, size: 10),
          SizedBox(width: 7),
          Text(
            'LIVE',
            style: TextStyle(
              color: LiveMonitoringPage.green,
              fontWeight: FontWeight.w900,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _LiveVideoSurface extends StatelessWidget {
  final VideoController controller;
  final bool isConnecting;
  final bool hasError;

  const _LiveVideoSurface({
    required this.controller,
    required this.isConnecting,
    required this.hasError,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Video(controller: controller, fit: BoxFit.cover, fill: Colors.black),
        if (hasError) ...[
          CustomPaint(painter: _LiveStreetPainter()),
          DecoratedBox(
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.20),
            ),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.58),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: LiveMonitoringPage.orange),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.warning_amber_rounded,
                      color: LiveMonitoringPage.orange,
                      size: 18,
                    ),
                    SizedBox(width: 10),
                    Text(
                      'HLS masih gagal dimuat, cek koneksi/codec desktop',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ] else if (isConnecting)
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.58),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: LiveMonitoringPage.line),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: LiveMonitoringPage.blue,
                    ),
                  ),
                  SizedBox(width: 10),
                  Text(
                    'Menghubungkan HLS Camera 1...',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _StreamSourceBadge extends StatelessWidget {
  final CctvCameraConfig camera;

  const _StreamSourceBadge({required this.camera});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: LiveMonitoringPage.blue.withValues(alpha: 0.45),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.link, color: LiveMonitoringPage.blue, size: 14),
          const SizedBox(width: 7),
          Text(
            'Source: ${camera.code} Bina Marga HLS',
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class _ToolbarButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ToolbarButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('$label requested'))),
      borderRadius: BorderRadius.circular(6),
      child: Container(
        height: 32,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: LiveMonitoringPage.line),
        ),
        child: Row(
          children: [
            Icon(icon, size: 17),
            const SizedBox(width: 7),
            Text(
              label,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}

class _IconFrame extends StatelessWidget {
  final IconData icon;

  const _IconFrame({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: LiveMonitoringPage.line),
      ),
      child: Icon(icon, size: 19),
    );
  }
}

class _Timestamp extends StatelessWidget {
  const _Timestamp();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black.withValues(alpha: 0.68),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: const Text(
        '21-05-2026  14:30:45',
        style: TextStyle(fontFamily: 'monospace', fontSize: 16),
      ),
    );
  }
}

class _AiDetection {
  final String id;
  final String vehicleType;
  final Rect box;
  final String? plateNumber;
  final String? violationType;
  final String status;
  final double confidence;
  final int durationSeconds;
  final String? zone;
  final Rect? previousBox;

  const _AiDetection({
    required this.id,
    required this.vehicleType,
    required this.box,
    required this.status,
    required this.confidence,
    required this.durationSeconds,
    this.plateNumber,
    this.violationType,
    this.zone,
    this.previousBox,
  });

  bool get isViolation => status == 'VIOLATION' || violationType != null;

  String get label {
    final normalized = vehicleType.toLowerCase();
    if (normalized.contains('motor')) return 'MOTORCYCLE';
    if (normalized.contains('bus')) return 'BUS';
    if (normalized.contains('truck')) return 'TRUCK';
    if (normalized.contains('bicycle')) return 'BICYCLE';
    return 'CAR';
  }

  Color get color {
    if (isViolation) return LiveMonitoringPage.red;
    if (label == 'BUS') return LiveMonitoringPage.purple;
    if (label == 'MOTORCYCLE') return LiveMonitoringPage.orange;
    return LiveMonitoringPage.green;
  }

  _AiDetection copyWith({Rect? previousBox}) {
    return _AiDetection(
      id: id,
      vehicleType: vehicleType,
      box: box,
      status: status,
      confidence: confidence,
      durationSeconds: durationSeconds,
      plateNumber: plateNumber,
      violationType: violationType,
      zone: zone,
      previousBox: previousBox ?? this.previousBox,
    );
  }

  static _AiDetection? fromJson(Map<String, dynamic> json) {
    final rawBox = json['bounding_box'];
    if (rawBox is! List || rawBox.length < 4) return null;
    final values = rawBox.map((value) => (value as num).toDouble()).toList();
    return _AiDetection(
      id: (json['tracking_id'] ?? '-').toString().replaceFirst('track_', ''),
      vehicleType: (json['vehicle_type'] ?? 'vehicle').toString(),
      box: Rect.fromLTRB(values[0], values[1], values[2], values[3]),
      plateNumber: json['plate_number']?.toString(),
      violationType: json['violation_type']?.toString(),
      status: (json['violation_status'] ?? 'DETECTED').toString(),
      confidence: ((json['confidence_score'] as num?) ?? 0).toDouble(),
      durationSeconds: ((json['duration_in_zone'] as num?) ?? 0).round(),
      zone: json['current_zone']?.toString(),
    );
  }

  static List<_AiDetection> fallback() {
    return const [
      _AiDetection(
        id: '12',
        vehicleType: 'bus',
        box: Rect.fromLTRB(96, 78, 342, 310),
        status: 'CLEAR',
        confidence: 0.91,
        durationSeconds: 18,
        zone: 'Bus Lane Zone',
      ),
      _AiDetection(
        id: '23',
        vehicleType: 'car',
        box: Rect.fromLTRB(688, 350, 838, 510),
        status: 'VIOLATION',
        confidence: 0.92,
        durationSeconds: 95,
        plateNumber: 'B 1234 ABC',
        violationType: 'ILLEGAL_PARKING',
        zone: 'No Parking Zone 1',
      ),
      _AiDetection(
        id: '30',
        vehicleType: 'motorcycle',
        box: Rect.fromLTRB(152, 484, 270, 642),
        status: 'CLEAR',
        confidence: 0.88,
        durationSeconds: 7,
        zone: 'Traffic Lane',
      ),
    ];
  }
}

class _DetectionOverlay extends StatelessWidget {
  final List<_AiDetection> detections;
  final int frameWidth;
  final int frameHeight;
  final bool sampleMode;

  const _DetectionOverlay({
    required this.detections,
    required this.frameWidth,
    required this.frameHeight,
    required this.sampleMode,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;
        final scale = math.max(width / frameWidth, height / frameHeight);
        final dx = (width - frameWidth * scale) / 2;
        final dy = (height - frameHeight * scale) / 2;

        return Stack(
          children: [
            for (final detection in detections)
              AnimatedPositioned(
                key: ValueKey(detection.id),
                duration: const Duration(milliseconds: 680),
                curve: Curves.linear,
                left: dx + detection.box.left * scale,
                top: dy + detection.box.top * scale,
                width: detection.box.width * scale,
                height: detection.box.height * scale,
                child: _ObjectBox(detection: detection, sampleMode: sampleMode),
              ),
          ],
        );
      },
    );
  }
}

class _ObjectBox extends StatelessWidget {
  final _AiDetection detection;
  final bool sampleMode;

  const _ObjectBox({required this.detection, required this.sampleMode});

  @override
  Widget build(BuildContext context) {
    final small = detection.box.width < 130;
    final color = detection.color;
    return DecoratedBox(
      decoration: BoxDecoration(border: Border.all(color: color, width: 2)),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: -1,
            top: -29,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: small ? 6 : 9,
                vertical: 5,
              ),
              decoration: BoxDecoration(
                color: color,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(4),
                  topRight: Radius.circular(4),
                ),
              ),
              child: Text(
                detection.label,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: small ? 10 : 13,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
          Positioned(
            left: 6,
            top: 6,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
              color: Colors.black.withValues(alpha: 0.45),
              child: Text(
                'ID: ${detection.id}${sampleMode ? ' DEMO' : ''}',
                style: TextStyle(
                  color: color,
                  fontSize: small ? 9 : 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SelectedObjectCard extends StatelessWidget {
  final _AiDetection detection;

  const _SelectedObjectCard({required this.detection});

  @override
  Widget build(BuildContext context) {
    final plate = detection.plateNumber ?? 'UNKNOWN';
    final violationLabel = (detection.violationType ?? 'DETECTED').replaceAll(
      '_',
      ' ',
    );
    final duration = Duration(seconds: detection.durationSeconds);
    final durationText =
        '${duration.inMinutes.toString().padLeft(2, '0')}:${(duration.inSeconds % 60).toString().padLeft(2, '0')}';

    return Container(
      width: 200,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xD90B1420),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: LiveMonitoringPage.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: const [
              Expanded(
                child: Text(
                  'Selected Object',
                  style: TextStyle(
                    color: LiveMonitoringPage.green,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Icon(Icons.close, color: LiveMonitoringPage.muted, size: 16),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  plate,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: detection.color.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  detection.label,
                  style: TextStyle(
                    color: detection.color,
                    fontWeight: FontWeight.w900,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          _ObjectInfo(label: 'Tracking ID', value: detection.id),
          _ObjectInfo(
            label: 'Confidence',
            value: '${(detection.confidence * 100).toStringAsFixed(0)}%',
          ),
          const _ObjectInfo(label: 'Speed', value: '0 km/h'),
          _ObjectInfo(label: 'Zone', value: detection.zone ?? '-'),
          const _ObjectInfo(label: 'First Seen', value: 'Realtime'),
          _ObjectInfo(
            label: 'Duration',
            value: durationText,
            valueColor: detection.isViolation
                ? LiveMonitoringPage.red
                : LiveMonitoringPage.green,
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: detection.color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: detection.color.withValues(alpha: 0.55),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      detection.isViolation
                          ? Icons.warning_amber_rounded
                          : Icons.check_circle_outline,
                      color: detection.color,
                      size: 18,
                    ),
                    const SizedBox(width: 7),
                    Text(
                      violationLabel,
                      style: TextStyle(
                        color: detection.color,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  detection.isViolation
                      ? 'Violation Detected'
                      : 'Vehicle Detected',
                  style: TextStyle(color: detection.color, fontSize: 13),
                ),
                const SizedBox(height: 8),
                const Text('Threshold: 60s', style: TextStyle(fontSize: 13)),
                const SizedBox(height: 5),
                Text.rich(
                  TextSpan(
                    children: [
                      const TextSpan(text: 'Status: '),
                      TextSpan(
                        text: detection.isViolation ? 'ONGOING' : 'TRACKING',
                        style: TextStyle(
                          color: detection.color,
                          fontWeight: FontWeight.w900,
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

class _ObjectInfo extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _ObjectInfo({
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: LiveMonitoringPage.muted,
                fontSize: 13,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: valueColor ?? Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _ViolationAlert extends StatelessWidget {
  final String plate;
  final String type;
  final String location;
  final String duration;
  final Color color;
  final int seed;

  const _ViolationAlert({
    required this.plate,
    required this.type,
    required this.location,
    required this.duration,
    required this.color,
    required this.seed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 96,
      margin: const EdgeInsets.fromLTRB(0, 0, 0, 10),
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.05),
        border: Border(
          top: BorderSide(color: LiveMonitoringPage.line),
          bottom: BorderSide(color: LiveMonitoringPage.line),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 70,
            height: 64,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: Colors.white.withValues(alpha: 0.06),
            ),
            child: CustomPaint(
              painter: _ThumbPainter(seed: seed, color: color),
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
                    fontWeight: FontWeight.w900,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  location,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: 3),
                Text(
                  'Duration: $duration',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: LiveMonitoringPage.muted,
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
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  type,
                  style: TextStyle(
                    color: color,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Icon(Icons.circle, size: 7, color: color),
            ],
          ),
        ],
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;

  const _ControlButton({required this.icon});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Camera command sent'))),
      borderRadius: BorderRadius.circular(6),
      child: Container(
        width: 38,
        height: 36,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: LiveMonitoringPage.line),
        ),
        child: Icon(icon, size: 19),
      ),
    );
  }
}

class _SelectField extends StatelessWidget {
  final String label;

  const _SelectField({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: LiveMonitoringPage.line),
      ),
      child: Row(
        children: [
          Expanded(child: Text(label, style: const TextStyle(fontSize: 13))),
          const Icon(
            Icons.keyboard_arrow_down,
            size: 18,
            color: LiveMonitoringPage.muted,
          ),
        ],
      ),
    );
  }
}

class _StatusMetric extends StatelessWidget {
  final String label;
  final String value;

  const _StatusMetric({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 34),
      child: Row(
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(width: 7),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }
}

class _CameraCard extends StatelessWidget {
  final CctvCameraConfig camera;
  final bool selected;
  final int seed;
  final VoidCallback onTap;

  const _CameraCard({
    required this.camera,
    required this.selected,
    required this.seed,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(7),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(7),
          border: Border.all(
            color: selected ? const Color(0xFF245CFF) : LiveMonitoringPage.line,
            width: selected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(6),
                  topRight: Radius.circular(6),
                ),
                child: CustomPaint(
                  painter: _CameraThumbPainter(seed: seed),
                  child: Container(),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          camera.code,
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          camera.shortTitle,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: LiveMonitoringPage.muted,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Row(
                          children: [
                            Icon(
                              Icons.circle,
                              color: LiveMonitoringPage.green,
                              size: 8,
                            ),
                            SizedBox(width: 5),
                            Text('Online', style: TextStyle(fontSize: 12)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (selected)
                    const Icon(Icons.sensors, color: LiveMonitoringPage.blue),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LiveStreetPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bg = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFF344C58), Color(0xFF758066), Color(0xFF263039)],
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, bg);

    final tree = Paint()..color = const Color(0xFF1E4D33);
    for (var i = 0; i < 20; i++) {
      canvas.drawCircle(
        Offset(i * size.width / 19, 40 + (i % 4) * 18),
        38,
        tree,
      );
    }
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, 92),
      Paint()..color = Colors.black.withValues(alpha: 0.14),
    );

    final road = Path()
      ..moveTo(size.width * 0.30, 0)
      ..lineTo(size.width * 0.76, size.height)
      ..lineTo(size.width * 0.08, size.height)
      ..lineTo(size.width * 0.48, 0)
      ..close();
    canvas.drawPath(road, Paint()..color = const Color(0xFF323840));
    final road2 = Path()
      ..moveTo(size.width * 0.56, 0)
      ..lineTo(size.width * 1.00, size.height)
      ..lineTo(size.width * 0.72, size.height)
      ..lineTo(size.width * 0.44, 0)
      ..close();
    canvas.drawPath(road2, Paint()..color = const Color(0xFF343A41));

    final lane = Paint()
      ..color = Colors.white.withValues(alpha: 0.65)
      ..strokeWidth = 2;
    for (final pair in [
      (0.24, 0.16),
      (0.42, 0.36),
      (0.57, 0.57),
      (0.73, 0.82),
    ]) {
      canvas.drawLine(
        Offset(size.width * pair.$1, 0),
        Offset(size.width * pair.$2, size.height),
        lane,
      );
    }

    _drawBus(canvas, Offset(size.width * 0.22, size.height * 0.35), 240);
    _drawCar(
      canvas,
      Offset(size.width * 0.54, size.height * 0.30),
      82,
      const Color(0xFF22292E),
    );
    _drawCar(
      canvas,
      Offset(size.width * 0.56, size.height * 0.62),
      142,
      const Color(0xFF151B20),
    );
    _drawMotor(
      canvas,
      Offset(size.width * 0.78, size.height * 0.48),
      58,
      const Color(0xFF1B1F24),
    );
    _drawMotor(
      canvas,
      Offset(size.width * 0.20, size.height * 0.82),
      70,
      const Color(0xFF181D22),
    );

    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = Colors.black.withValues(alpha: 0.08),
    );
  }

  void _drawBus(Canvas canvas, Offset center, double width) {
    final rect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: width, height: width * 0.46),
      const Radius.circular(14),
    );
    canvas.drawRRect(rect, Paint()..color = const Color(0xFF1B6CB6));
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: center.translate(0, -width * 0.04),
          width: width * 0.78,
          height: width * 0.17,
        ),
        const Radius.circular(8),
      ),
      Paint()..color = const Color(0xFF182530),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: center.translate(0, width * 0.14),
          width: width * 0.66,
          height: width * 0.08,
        ),
        const Radius.circular(4),
      ),
      Paint()..color = const Color(0xFF223642),
    );
  }

  void _drawCar(Canvas canvas, Offset center, double width, Color color) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: center, width: width, height: width * 0.62),
        const Radius.circular(10),
      ),
      Paint()..color = color,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: center.translate(0, -width * 0.07),
          width: width * 0.56,
          height: width * 0.22,
        ),
        const Radius.circular(7),
      ),
      Paint()..color = const Color(0xFF7C8A89),
    );
    canvas.drawCircle(
      center.translate(-width * 0.32, width * 0.25),
      width * 0.06,
      Paint()..color = Colors.black,
    );
    canvas.drawCircle(
      center.translate(width * 0.32, width * 0.25),
      width * 0.06,
      Paint()..color = Colors.black,
    );
  }

  void _drawMotor(Canvas canvas, Offset center, double width, Color color) {
    final tire = Paint()..color = Colors.black87;
    canvas.drawCircle(
      center.translate(-width * 0.28, width * 0.22),
      width * 0.15,
      tire,
    );
    canvas.drawCircle(
      center.translate(width * 0.30, width * 0.20),
      width * 0.15,
      tire,
    );
    final frame = Paint()
      ..color = color
      ..strokeWidth = width * 0.13
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      center.translate(-width * 0.18, width * 0.08),
      center.translate(width * 0.20, -width * 0.10),
      frame,
    );
    canvas.drawCircle(
      center.translate(width * 0.02, -width * 0.22),
      width * 0.13,
      Paint()..color = const Color(0xFF252B31),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ThumbPainter extends CustomPainter {
  final int seed;
  final Color color;

  const _ThumbPainter({required this.seed, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = Color.lerp(const Color(0xFF233443), color, 0.12)!,
    );
    canvas.drawCircle(
      Offset(size.width * (0.35 + seed * 0.12), size.height * 0.42),
      20,
      Paint()..color = Colors.black.withValues(alpha: 0.14),
    );
    final bodyColor = seed == 1
        ? const Color(0xFF1B6CB6)
        : Color.lerp(Colors.white, color, 0.25)!;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(size.width * 0.52, size.height * 0.55),
          width: 44,
          height: 28,
        ),
        const Radius.circular(6),
      ),
      Paint()..color = bodyColor,
    );
    canvas.drawLine(
      Offset(4, size.height - 5),
      Offset(size.width - 4, size.height - 5),
      Paint()
        ..color = color
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant _ThumbPainter oldDelegate) => false;
}

class _CameraThumbPainter extends CustomPainter {
  final int seed;

  const _CameraThumbPainter({required this.seed});

  @override
  void paint(Canvas canvas, Size size) {
    final rng = math.Random(seed + 4);
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFF283A42), Color(0xFF657063), Color(0xFF252E35)],
        ).createShader(Offset.zero & size),
    );
    final road = Path()
      ..moveTo(size.width * (0.25 + rng.nextDouble() * 0.15), 0)
      ..lineTo(size.width * (0.70 + rng.nextDouble() * 0.12), size.height)
      ..lineTo(size.width * 0.12, size.height)
      ..lineTo(size.width * 0.45, 0)
      ..close();
    canvas.drawPath(road, Paint()..color = const Color(0xFF313942));
    for (var i = 0; i < 4; i++) {
      final x = size.width * (0.18 + i * 0.18);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(x, size.height * (0.50 + rng.nextDouble() * 0.25)),
            width: 30,
            height: 18,
          ),
          const Radius.circular(4),
        ),
        Paint()
          ..color = i == seed % 4
              ? const Color(0xFF1B6CB6)
              : const Color(0xFFD1D5DB),
      );
    }
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = Colors.black.withValues(alpha: 0.08),
    );
  }

  @override
  bool shouldRepaint(covariant _CameraThumbPainter oldDelegate) => false;
}
