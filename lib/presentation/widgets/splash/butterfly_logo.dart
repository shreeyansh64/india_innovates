import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Stylized layered butterfly (overlapping pink petals + curved body line).
class ButterflyLogo extends StatelessWidget {
  const ButterflyLogo({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    final h = size * 0.82;
    return SizedBox(
      width: size,
      height: h,
      child: CustomPaint(painter: _ButterflyPainter()),
    );
  }
}

class _ButterflyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w * 0.42;
    final cy = h * 0.52;

    // Curved antenna / body line (left)
    final body = Paint()
      ..color = const Color(0xFFE879A5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.018
      ..strokeCap = StrokeCap.round;
    final bodyPath = Path()
      ..moveTo(cx - w * 0.22, cy + h * 0.08)
      ..quadraticBezierTo(
        cx - w * 0.32,
        cy - h * 0.18,
        cx - w * 0.12,
        cy - h * 0.32,
      );
    canvas.drawPath(bodyPath, body);

    void drawPetal({
      required Offset center,
      required double rw,
      required double rh,
      required double rotation,
      required Color a,
      required Color b,
      double opacity = 0.85,
    }) {
      final r = Rect.fromCenter(center: center, width: rw, height: rh);
      final g = LinearGradient(
        colors: [
          a.withValues(alpha: opacity),
          b.withValues(alpha: opacity * 0.75),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(r);
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(rotation);
      canvas.translate(-center.dx, -center.dy);
      final paint = Paint()..shader = g;
      canvas.drawOval(r, paint);
      canvas.restore();
    }

    // Right wing stack (back → front)
    drawPetal(
      center: Offset(cx + w * 0.14, cy + h * 0.02),
      rw: w * 0.52,
      rh: h * 0.62,
      rotation: 0.12,
      a: const Color(0xFFFFB7D5),
      b: const Color(0xFFFF8FB8),
      opacity: 0.55,
    );
    drawPetal(
      center: Offset(cx + w * 0.1, cy - h * 0.02),
      rw: w * 0.46,
      rh: h * 0.55,
      rotation: 0.08,
      a: const Color(0xFFF06292),
      b: const Color(0xFFE91E8C),
      opacity: 0.45,
    );
    drawPetal(
      center: Offset(cx + w * 0.08, cy - h * 0.06),
      rw: w * 0.38,
      rh: h * 0.46,
      rotation: 0.05,
      a: const Color(0xFFE91E8C),
      b: const Color(0xFFC2185B),
      opacity: 0.5,
    );

    // Subtle highlight arc
    final gloss = Paint()
      ..color = Colors.white.withValues(alpha: 0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.012;
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(cx + w * 0.06, cy - h * 0.12),
        width: w * 0.28,
        height: h * 0.22,
      ),
      math.pi * 0.1,
      math.pi * 0.85,
      false,
      gloss,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
