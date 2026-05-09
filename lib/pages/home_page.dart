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
  BackgroundType currentType = BackgroundType.bubbles;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBackground(
        type: currentType,
        emoji: '😍',
        startStopAnimation: isAnimating,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    isAnimating = !isAnimating;
                  });
                },
                child: Text(
                  'Animated Background 🚀',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 32),
              DropdownButton<BackgroundType>(
                value: currentType,
                items: BackgroundType.values.map((type) {
                  return DropdownMenuItem(
                    value: type,
                    child: Text(type.name.toUpperCase()),
                  );
                }).toList(),
                onChanged: (newType) {
                  if (newType != null) {
                    setState(() {
                      currentType = newType;
                      isAnimating = true; // Ensure it plays when changed
                    });
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
