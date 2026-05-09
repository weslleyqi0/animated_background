import 'dart:math';

import 'package:flutter/material.dart';

class BubbblePainter extends CustomPainter {
  final double progress;

  BubbblePainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.green.withValues(alpha: 0.6)
      ..style = PaintingStyle.fill;
    final random = Random(123);

    for (var i = 0; i < 40; i++) {
      final baseX = random.nextDouble() * size.width;
      final baseY = random.nextDouble() * size.height;

      final radiusX = random.nextDouble() * 80 + 30;
      final radiusY = random.nextDouble() * 80 + 30;

      final phaseX = random.nextDouble() * 2 * pi;
      final phaseY = random.nextDouble() * 2 * pi;

      final speedX = random.nextInt(2) + 1;
      final speedY = random.nextInt(2) + 1;

      final x = baseX + radiusX * sin(progress * 2 * pi * speedX + phaseX);
      final y = baseY + radiusY * cos(progress * 2 * pi * speedY + phaseY);

      final sizePulse = 20 + 3 * sin(progress * 2 * pi * speedX + phaseX);

      canvas.drawCircle(Offset(x, y), sizePulse, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
