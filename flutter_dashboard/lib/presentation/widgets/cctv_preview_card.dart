import 'package:flutter/material.dart';
import 'package:flutter_dashboard/data/models/camera_model.dart';

class CctvPreviewCard extends StatelessWidget {
  final CameraModel camera;

  const CctvPreviewCard({super.key, required this.camera});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF0B0F12),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFF2B3944)),
                ),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: CustomPaint(painter: _RoadPainter()),
                    ),
                    Positioned(
                      left: 28,
                      top: 36,
                      child: _DetectionBox(label: 'car 0.93', color: Colors.cyanAccent),
                    ),
                    Positioned(
                      right: 42,
                      bottom: 40,
                      child: _DetectionBox(label: 'motorcycle 0.88', color: Colors.amberAccent),
                    ),
                    const Positioned(
                      right: 12,
                      top: 12,
                      child: Icon(Icons.fiber_manual_record, color: Colors.redAccent, size: 16),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(camera.cameraName, style: const TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text(camera.locationName, style: TextStyle(color: Colors.white.withValues(alpha: 0.68))),
          ],
        ),
      ),
    );
  }
}

class _DetectionBox extends StatelessWidget {
  final String label;
  final Color color;

  const _DetectionBox({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 128,
      height: 74,
      decoration: BoxDecoration(border: Border.all(color: color, width: 2)),
      child: Align(
        alignment: Alignment.topLeft,
        child: Container(
          color: color,
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          child: Text(label, style: const TextStyle(color: Colors.black, fontSize: 11)),
        ),
      ),
    );
  }
}

class _RoadPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final roadPaint = Paint()..color = const Color(0xFF26313A);
    final lanePaint = Paint()
      ..color = const Color(0xFFE7B10A)
      ..strokeWidth = 3;
    canvas.drawRect(Offset.zero & size, roadPaint);
    canvas.drawLine(Offset(size.width * 0.48, 0), Offset(size.width * 0.38, size.height), lanePaint);
    canvas.drawLine(Offset(size.width * 0.68, 0), Offset(size.width * 0.78, size.height), lanePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
