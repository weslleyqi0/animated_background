import 'package:animated_background/enums/background_type.dart';
import 'package:animated_background/widgets/animated_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:animated_background/providers/background_provider.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _iconController;

  @override
  void initState() {
    super.initState();
    _iconController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    // AnimatedIcons.play_pause: 0.0 is Play, 1.0 is Pause.
    // By default background is animating, so it should show Pause.
    _iconController.value = 1.0;
  }

  @override
  void dispose() {
    _iconController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final backgroundState = ref.watch(backgroundProvider);
    final notifier = ref.read(backgroundProvider.notifier);

    // Sync icon with the global state
    if (backgroundState.isAnimating) {
      _iconController.forward();
    } else {
      _iconController.reverse();
    }

    return Scaffold(
      body: AnimatedBackground(
        type: backgroundState.type,
        emoji: '😍',
        startStopAnimation: backgroundState.isAnimating,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Column(
                children: [
                  const Text(
                    'Animated Background',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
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
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: () => notifier.toggleAnimation(),
                    child: AnimatedIcon(
                      icon: AnimatedIcons.play_pause,
                      progress: _iconController,
                      size: 60,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
