import 'package:animated_background/enums/background_type.dart';
import 'package:animated_background/widgets/animated_background.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isAnimating = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBackground(
        type: BackgroundType.bubbles,
        emoji: '😍',
        startStopAnimation: isAnimating,
        child: Center(
          child: GestureDetector(
            onTap: () {
              setState(() {
                isAnimating = !isAnimating;
              });
            },
            child: Text(
              'Animated Background 🚀',
              style: TextStyle(fontSize: 24),
            ),
          ),
        ),
      ),
    );
  }
}
