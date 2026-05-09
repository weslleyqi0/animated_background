import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:animated_background/enums/background_type.dart';

class BackgroundState {
  final bool isAnimating;
  final BackgroundType type;

  BackgroundState({required this.isAnimating, required this.type});

  BackgroundState copyWith({bool? isAnimating, BackgroundType? type}) {
    return BackgroundState(
      isAnimating: isAnimating ?? this.isAnimating,
      type: type ?? this.type,
    );
  }
}

class BackgroundNotifier extends Notifier<BackgroundState> {
  @override
  BackgroundState build() {
    return BackgroundState(
      isAnimating: true,
      type: BackgroundType.bubbles,
    );
  }

  void toggleAnimation() {
    state = state.copyWith(isAnimating: !state.isAnimating);
  }

  void setType(BackgroundType newType) {
    state = state.copyWith(type: newType, isAnimating: true);
  }
}

final backgroundProvider = NotifierProvider<BackgroundNotifier, BackgroundState>(
  () => BackgroundNotifier(),
);
