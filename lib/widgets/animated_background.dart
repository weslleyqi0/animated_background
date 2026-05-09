import 'package:animated_background/enums/background_type.dart';
import 'package:animated_background/painters/bubbble_painter.dart';
import 'package:animated_background/painters/particles_painter.dart';
import 'package:animated_background/painters/wave_painter.dart';
import 'package:flutter/material.dart';

class AnimatedBackground extends StatefulWidget {
  final BackgroundType type;
  final Widget child;

  const AnimatedBackground({
    super.key,
    required this.type,
    required this.child,
  });

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return switch (widget.type) {
              BackgroundType.bubbles => CustomPaint(
                painter: BubbblePainter(_controller.value),
                size: Size.infinite,
              ),
              BackgroundType.waves => CustomPaint(
                painter: WavePainter(_controller.value),
                size: Size.infinite,
              ),
              BackgroundType.particles => CustomPaint(
                painter: ParticlesPainter(_controller.value),
                size: Size.infinite,
              ),
            };
          },
        ),
        widget.child,
      ],
    );
  }
}
