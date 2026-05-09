import 'dart:math';
import 'package:flutter/material.dart';

class EmojiRainPainter extends CustomPainter {
  final double progress;
  final String emoji;

  EmojiRainPainter(this.progress, this.emoji);

  @override
  void paint(Canvas canvas, Size size) {
    final random = Random(42);

    final textPainter = TextPainter(
      text: TextSpan(text: emoji, style: const TextStyle(fontSize: 18)),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();

    for (var i = 0; i < 30; i++) {
      final baseX = random.nextDouble() * size.width;

      final interval = size.height + 50;
      final baseY = random.nextDouble() * interval;

      // 1, 2, or 3 full screen drops per 10s loop
      final intSpeed = random.nextInt(3) + 1;

      double y = baseY + (progress * intSpeed * interval);
      y = y % interval - 40; // allows starting off-screen

      final swaySpeed = random.nextInt(3) + 1;
      final phaseX = random.nextDouble() * 2 * pi;
      final swayOffset = sin(progress * 2 * pi * swaySpeed + phaseX) * 20;
      final x = baseX + swayOffset;

      // Scale between 0.6x and 2.2x
      final scale = random.nextDouble() * 1.2 + 0.5;

      canvas.save();
      canvas.translate(x, y);
      canvas.scale(scale);
      textPainter.paint(canvas, Offset.zero);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
