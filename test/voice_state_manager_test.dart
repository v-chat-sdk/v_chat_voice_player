// Copyright 2023, the hatemragab project author.
// All rights reserved. Use of this source code is governed by a
// MIT license that can be found in the LICENSE file.

import 'package:flutter_test/flutter_test.dart';
import 'package:v_chat_voice_player/src/helpers/voice_state_manager.dart';
import 'package:v_chat_voice_player/v_chat_voice_player.dart';

void main() {
  group('VoiceStateManager', () {
    test('clamps playback position to valid bounds', () {
      expect(
        VoiceStateManager.calculateCurrentMillSeconds(
          const Duration(seconds: -1),
          const Duration(seconds: 10),
        ),
        0,
      );
      expect(
        VoiceStateManager.calculateCurrentMillSeconds(
          const Duration(seconds: 12),
          const Duration(seconds: 10),
        ),
        10000,
      );
      expect(
        VoiceStateManager.calculateCurrentMillSeconds(
          const Duration(seconds: 1),
          Duration.zero,
        ),
        0,
      );
    });

    test('builds derived state values consistently', () {
      final state = VoiceStateManager.createUpdatedState(
        playStatus: PlayStatus.playing,
        speed: PlaySpeed.x1_5,
        isSeeking: false,
        currentDuration: const Duration(seconds: 15),
        maxDuration: const Duration(seconds: 60),
        isListened: true,
      );

      expect(state.currentMillSeconds, 15000);
      expect(state.maxMillSeconds, 60000);
      expect(state.progress, .25);
      expect(state.remainingTimeText, '00:15');
      expect(state.speedDisplayText, '1.50x');
      expect(state.isAnimating, isTrue);
      expect(state.isListened, isTrue);
    });

    test('describes allowed playback transitions', () {
      expect(
        VoiceStateManager.canTransitionTo(
          PlayStatus.init,
          PlayStatus.downloading,
        ),
        isTrue,
      );
      expect(
        VoiceStateManager.canTransitionTo(PlayStatus.init, PlayStatus.playing),
        isFalse,
      );
      expect(
        VoiceStateManager.canTransitionTo(
          PlayStatus.downloadError,
          PlayStatus.downloading,
        ),
        isTrue,
      );
    });
  });
}
