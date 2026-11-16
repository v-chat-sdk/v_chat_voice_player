// Copyright 2023, the hatemragab project author.
// All rights reserved. Use of this source code is governed by a
// MIT license that can be found in the LICENSE file.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:v_chat_voice_player/v_chat_voice_player.dart';

void main() {
  group('public playback API', () {
    test('cycles through every supported speed', () {
      var speed = PlaySpeed.x1;

      final sequence = <PlaySpeed>[];
      for (var i = 0; i < PlaySpeed.values.length; i++) {
        sequence.add(speed);
        speed = speed.next;
      }

      expect(sequence, PlaySpeed.values);
      expect(speed, PlaySpeed.x1);
      expect(PlaySpeed.x1_75.getSpeed, 1.75);
      expect(PlaySpeed.x2.displayString, '2.00x');
    });

    test('creates a consistent initial state', () {
      final state = VoiceStateModel.initial();

      expect(state.playStatus, PlayStatus.init);
      expect(state.speed, PlaySpeed.x1);
      expect(state.maxDuration, const Duration(minutes: 25));
      expect(state.remainingTimeText, '25:00');
      expect(state.progress, 0);
      expect(state.isListened, isFalse);
    });

    test('copyWith preserves values that are not replaced', () {
      final initial = VoiceStateModel.initial(
        maxDuration: const Duration(seconds: 30),
      );
      final updated = initial.copyWith(
        playStatus: PlayStatus.playing,
        currentDuration: const Duration(seconds: 10),
        currentMillSeconds: 10000,
        isListened: true,
      );

      expect(updated.playStatus, PlayStatus.playing);
      expect(updated.currentDuration, const Duration(seconds: 10));
      expect(updated.maxDuration, initial.maxDuration);
      expect(updated.isListened, isTrue);
      expect(updated, isNot(initial));
    });

    test('remaining duration never becomes negative', () {
      final state = VoiceStateModel.initial(
        maxDuration: const Duration(seconds: 5),
      ).copyWith(currentDuration: const Duration(seconds: 8));

      expect(state.remainingDuration, Duration.zero);
    });
  });

  group('configuration validation', () {
    test('copyWith updates only the selected visualizer values', () {
      const config = VoiceVisualizerConfig();

      final updated = config.copyWith(barCount: 24, height: 48);

      expect(updated.barCount, 24);
      expect(updated.height, 48);
      expect(updated.barSpacing, config.barSpacing);
      expect(updated.enableBarAnimations, config.enableBarAnimations);
    });

    test('rejects invalid visualizer dimensions', () {
      expect(() => VoiceVisualizerConfig(barCount: 0), throwsAssertionError);
      expect(
        () => VoiceVisualizerConfig(height: 4, minBarHeight: 5),
        throwsAssertionError,
      );
    });

    test('preserves theme-friendly color defaults', () {
      const config = VoiceColorConfig();

      expect(config.activeSliderColor, Colors.red);
      expect(config.notActiveSliderColor, isNull);
    });
  });
}
