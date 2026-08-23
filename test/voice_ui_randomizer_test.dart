// Copyright 2023, the hatemragab project author.
// All rights reserved. Use of this source code is governed by a
// MIT license that can be found in the LICENSE file.

import 'package:flutter_test/flutter_test.dart';
import 'package:v_chat_voice_player/src/helpers/voice_ui_randomizer.dart';

void main() {
  group('VoiceUIRandomizer', () {
    test('generates a stable waveform for the same message', () {
      final first = VoiceUIRandomizer(messageId: 'message-42', barCount: 20);
      final second = VoiceUIRandomizer(messageId: 'message-42', barCount: 20);

      expect(first.customBarHeights, second.customBarHeights);
      expect(first.customBarHeights, hasLength(20));
      expect(first.customBarHeights.every((height) => height >= 4), isTrue);
    });

    test('returns an immutable height list', () {
      final randomizer = VoiceUIRandomizer(messageId: 'message', barCount: 4);

      expect(() => randomizer.customBarHeights.add(12), throwsUnsupportedError);
    });

    test('rejects invalid input', () {
      expect(
        () => VoiceUIRandomizer(messageId: 'message', barCount: 0),
        throwsAssertionError,
      );
      expect(
        () => VoiceUIRandomizer(
          messageId: 'message',
          barCount: 4,
          config: const VoiceUIRandomConfig(heightList: []),
        ),
        throwsAssertionError,
      );
    });
  });
}
