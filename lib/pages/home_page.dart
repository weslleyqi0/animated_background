import 'package:animated_background/enums/background_type.dart';
import 'package:animated_background/widgets/animated_background.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBackground(
        type: BackgroundType.particles,
        child: Center(
          child: Text('Animated Background 🚀', style: TextStyle(fontSize: 24)),
        ),
      ),
    );
  }
}
