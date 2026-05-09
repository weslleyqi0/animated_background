import 'package:animated_background/enums/background_type.dart';
import 'package:animated_background/widgets/animated_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:animated_background/providers/background_provider.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final backgroundState = ref.watch(backgroundProvider);
    final notifier = ref.read(backgroundProvider.notifier);

    return Scaffold(
      body: AnimatedBackground(
        type: backgroundState.type,
        emoji: '😍',
        startStopAnimation: backgroundState.isAnimating,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                onTap: () {
                  notifier.toggleAnimation();
                },
                child: Text(
                  'Animated Background 🚀',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 32),
              DropdownButton<BackgroundType>(
                value: backgroundState.type,
                items: BackgroundType.values.map((type) {
                  return DropdownMenuItem(
                    value: type,
                    child: Text(type.name.toUpperCase()),
                  );
                }).toList(),
                onChanged: (newType) {
                  if (newType != null) {
                    notifier.setType(newType);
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

