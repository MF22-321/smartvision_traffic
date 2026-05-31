import 'package:flutter/material.dart';
import 'package:flutter_dashboard/data/models/hotspot_model.dart';

class HeatmapWidget extends StatelessWidget {
  final List<HotspotModel> hotspots;

  const HeatmapWidget({super.key, required this.hotspots});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              children: [
                Positioned.fill(child: CustomPaint(painter: _MapGridPainter())),
                for (var index = 0; index < hotspots.length; index++)
                  Positioned(
                    left: constraints.maxWidth * (0.22 + index * 0.23),
                    top: constraints.maxHeight * (0.30 + (index % 2) * 0.22),
                    child: _HotspotMarker(hotspot: hotspots[index]),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _HotspotMarker extends StatelessWidget {
  final HotspotModel hotspot;

  const _HotspotMarker({required this.hotspot});

  @override
  Widget build(BuildContext context) {
    final color = switch (hotspot.riskLevel) {
      'high' => Colors.redAccent,
      'medium' => Colors.orangeAccent,
      _ => Colors.greenAccent,
    };

    return Column(
      children: [
        Container(
          width: 32 + hotspot.totalViolations.toDouble(),
          height: 32 + hotspot.totalViolations.toDouble(),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.28),
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 2),
          ),
          child: Icon(Icons.location_on, color: color, size: 22),
        ),
        const SizedBox(height: 4),
        Text(hotspot.locationName, style: const TextStyle(fontWeight: FontWeight.w700)),
      ],
    );
  }
}

class _MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final background = Paint()..color = const Color(0xFF1B252C);
    final road = Paint()
      ..color = const Color(0xFF2C3B45)
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round;
    final thinRoad = Paint()
      ..color = const Color(0xFF354852)
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    canvas.drawRect(Offset.zero & size, background);
    canvas.drawLine(Offset(0, size.height * 0.38), Offset(size.width, size.height * 0.48), road);
    canvas.drawLine(Offset(size.width * 0.12, 0), Offset(size.width * 0.64, size.height), road);
    canvas.drawLine(Offset(size.width * 0.05, size.height * 0.78), Offset(size.width, size.height * 0.18), thinRoad);
    canvas.drawLine(Offset(size.width * 0.80, 0), Offset(size.width * 0.30, size.height), thinRoad);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
