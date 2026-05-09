import 'package:animated_background/enums/background_type.dart';
import 'package:animated_background/painters/bubbble_painter.dart';
import 'package:animated_background/painters/particles_painter.dart';
import 'package:animated_background/painters/wave_painter.dart';
import 'package:animated_background/painters/emoji_rain_painter.dart';
import 'package:flutter/material.dart';

class AnimatedBackground extends StatefulWidget {
  final BackgroundType type;
  final String? emoji;
  final bool? startStopAnimation;
  final Widget child;

  const AnimatedBackground({
    super.key,
    required this.type,
    this.emoji,
    this.startStopAnimation = false,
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
    );
    if (widget.startStopAnimation == true) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(AnimatedBackground oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.startStopAnimation != oldWidget.startStopAnimation) {
      if (widget.startStopAnimation == true) {
        _controller.repeat();
      } else {
        _controller.stop();
      }
    }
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
        AnimatedOpacity(
          opacity: widget.startStopAnimation == true ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 300),
          child: AnimatedBuilder(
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
                BackgroundType.emojiRain => CustomPaint(
                  painter: EmojiRainPainter(
                    _controller.value,
                    widget.emoji ?? '❄️',
                  ),
                  size: Size.infinite,
                ),
              };
            },
          ),
        ),
        widget.child,
      ],
    );
  }
}
