import 'dart:math' as math;

import 'package:flutter/material.dart';

class QiblaCompass extends StatelessWidget {
  const QiblaCompass({super.key, required this.bearing});

  final double bearing;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      height: 250,
      child: CustomPaint(
        painter: QiblaCompassPainter(
          bearing: bearing,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}

class QiblaCompassPainter extends CustomPainter {
  QiblaCompassPainter({required this.bearing, required this.color});

  final double bearing;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = math.min(size.width, size.height) / 2;
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..color = color.withValues(alpha: 0.25);
    final needlePaint = Paint()
      ..style = PaintingStyle.fill
      ..color = color;
    final guidePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = color.withValues(alpha: 0.45);

    canvas.drawCircle(center, radius - 8, ringPaint);
    canvas.drawLine(
      Offset(center.dx, 16),
      Offset(center.dx, size.height - 16),
      guidePaint,
    );
    canvas.drawLine(
      Offset(16, center.dy),
      Offset(size.width - 16, center.dy),
      guidePaint,
    );

    final angle = (bearing - 90) * math.pi / 180;
    final tip = Offset(
      center.dx + math.cos(angle) * (radius - 34),
      center.dy + math.sin(angle) * (radius - 34),
    );
    final left = Offset(
      center.dx + math.cos(angle + 2.5) * 34,
      center.dy + math.sin(angle + 2.5) * 34,
    );
    final right = Offset(
      center.dx + math.cos(angle - 2.5) * 34,
      center.dy + math.sin(angle - 2.5) * 34,
    );
    final path = Path()
      ..moveTo(tip.dx, tip.dy)
      ..lineTo(left.dx, left.dy)
      ..lineTo(center.dx, center.dy)
      ..lineTo(right.dx, right.dy)
      ..close();
    canvas.drawPath(path, needlePaint);

    final textPainter = TextPainter(
      text: TextSpan(
        text: 'N',
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w900,
          fontSize: 20,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    textPainter.paint(canvas, Offset(center.dx - 7, 4));
  }

  @override
  bool shouldRepaint(covariant QiblaCompassPainter oldDelegate) {
    return oldDelegate.bearing != bearing || oldDelegate.color != color;
  }
}
