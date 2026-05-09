import 'dart:math';

import 'package:flutter/material.dart';

class ParticlesPainter extends CustomPainter {
  final double progress;

  ParticlesPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.indigo.withValues(alpha: 0.9)
      ..style = PaintingStyle.fill;
    final random = Random(42);

    for (var i = 0; i < 400; i++) {
      final baseX = random.nextDouble() * size.width;
      final baseY = random.nextDouble() * size.height;

      final radiusX = random.nextDouble() * 60 + 20;
      final radiusY = random.nextDouble() * 60 + 20;

      final phaseX = random.nextDouble() * 2 * pi;
      final phaseY = random.nextDouble() * 2 * pi;

      final speedX = random.nextInt(2) + 1;
      final speedY = random.nextInt(2) + 1;

      final x = baseX + radiusX * sin(progress * 2 * pi * speedX + phaseX);
      final y = baseY + radiusY * cos(progress * 2 * pi * speedY + phaseY);

      canvas.drawCircle(Offset(x, y), 2, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
