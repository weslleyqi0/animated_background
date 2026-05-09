import 'dart:math';

import 'package:flutter/material.dart';

class WavePainter extends CustomPainter {
  final double progress;

  WavePainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    _drawWave(
      canvas: canvas,
      size: size,
      color: Colors.blueAccent.withValues(alpha: 0.3),
      amplitude: 25,
      frequency: 1.5,
      phaseOffset: 0,
      speed: 1,
    );

    _drawWave(
      canvas: canvas,
      size: size,
      color: Colors.lightBlue.withValues(alpha: 0.4),
      amplitude: 35,
      frequency: 1.0,
      phaseOffset: pi / 2,
      speed: 2,
    );

    _drawWave(
      canvas: canvas,
      size: size,
      color: Colors.cyan.withValues(alpha: 0.5),
      amplitude: 20,
      frequency: 2.0,
      phaseOffset: pi,
      speed: -1,
    );
  }

  void _drawWave({
    required Canvas canvas,
    required Size size,
    required Color color,
    required double amplitude,
    required double frequency,
    required double phaseOffset,
    required int speed,
  }) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    
    for (double x = 0; x <= size.width; x++) {
      final normalizedX = x / size.width;
      
      final y = sin(normalizedX * frequency * 2 * pi + progress * speed * 2 * pi + phaseOffset) * amplitude + size.height / 2;

      if (x == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}