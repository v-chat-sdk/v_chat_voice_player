// Copyright 2023, the hatemragab project author.
// All rights reserved. Use of this source code is governed by a
// MIT license that can be found in the LICENSE file.

import 'package:material_ui/material_ui.dart';
import 'package:v_chat_voice_player/v_chat_voice_player.dart';
import 'package:v_platform/v_platform.dart';

typedef VoicePreviewBuilder = Widget Function(
  BuildContext context,
  VVoiceMessageController controller,
);

enum VoiceShowcaseCategory {
  all('All examples', Icons.dashboard_customize_outlined),
  essentials('Essentials', Icons.play_circle_outline_rounded),
  waveforms('Waveforms', Icons.graphic_eq_rounded),
  controls('Controls', Icons.tune_rounded),
  messaging('Messaging', Icons.forum_outlined);

  const VoiceShowcaseCategory(this.label, this.icon);

  final String label;
  final IconData icon;
}

class VoiceShowcaseItem {
  const VoiceShowcaseItem({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.accentColor,
    required this.properties,
    required this.code,
    required this.previewBuilder,
  });

  final String id;
  final String title;
  final String description;
  final VoiceShowcaseCategory category;
  final Color accentColor;
  final List<String> properties;
  final String code;
  final VoicePreviewBuilder previewBuilder;
}

const showcaseAudioUrl =
    'https://dl.espressif.com/dl/audio/ff-16b-2c-44100hz.mp3';

VPlatformFile createShowcaseAudioSource() =>
    VPlatformFile.fromUrl(networkUrl: showcaseAudioUrl);

List<VoiceShowcaseItem> buildVoiceShowcaseCatalog() {
  return [
    VoiceShowcaseItem(
      id: 'default-player',
      title: 'Default player',
      description:
          'Start with one controller and zero visual configuration. The '
          'package supplies the waveform, timer, playback button, and speed.',
      category: VoiceShowcaseCategory.essentials,
      accentColor: const Color(0xFF0F766E),
      properties: const ['Zero config', 'Animated bars', 'Speed control'],
      code: r'''VVoiceMessageView(
  controller: controller,
)''',
      previewBuilder: (context, controller) =>
          VVoiceMessageView(controller: controller),
    ),
    VoiceShowcaseItem(
      id: 'compact-player',
      title: 'Compact minimal',
      description:
          'A lightweight treatment for dense lists, comments, and small chat '
          'bubbles without the speed control.',
      category: VoiceShowcaseCategory.essentials,
      accentColor: const Color(0xFF475569),
      properties: const ['Simple icon', 'No speed', 'Transparent surface'],
      code: r'''VVoiceMessageView(
  controller: controller,
  containerConfig: const VoiceContainerConfig(
    backgroundColor: Colors.transparent,
    borderRadius: 0,
    containerPadding: EdgeInsets.zero,
  ),
  buttonConfig: const VoiceButtonConfig(
    useSimplePlayIcon: true,
    simpleIconSize: 30,
  ),
  speedConfig: const VoiceSpeedConfig(
    showSpeedControl: false,
  ),
  visualizerConfig: const VoiceVisualizerConfig(
    height: 30,
    barCount: 24,
    barSpacing: 1.5,
  ),
)''',
      previewBuilder: (context, controller) => VVoiceMessageView(
        controller: controller,
        containerConfig: const VoiceContainerConfig(
          backgroundColor: Colors.transparent,
          borderRadius: 0,
          containerPadding: EdgeInsets.zero,
        ),
        buttonConfig: const VoiceButtonConfig(
          useSimplePlayIcon: true,
          simpleIconSize: 30,
        ),
        speedConfig: const VoiceSpeedConfig(showSpeedControl: false),
        visualizerConfig: const VoiceVisualizerConfig(
          height: 30,
          barCount: 24,
          barSpacing: 1.5,
        ),
      ),
    ),
    VoiceShowcaseItem(
      id: 'traditional-slider',
      title: 'Traditional slider',
      description:
          'Swap the waveform for a familiar seek slider while preserving the '
          'same playback, duration, and speed behavior.',
      category: VoiceShowcaseCategory.waveforms,
      accentColor: const Color(0xFF15803D),
      properties: const ['Seek slider', 'Custom colors', 'Rounded container'],
      code: r'''VVoiceMessageView(
  controller: controller,
  visualizerConfig: const VoiceVisualizerConfig(
    showVisualizer: false,
  ),
  colorConfig: const VoiceColorConfig(
    activeSliderColor: Color(0xFF15803D),
    notActiveSliderColor: Color(0xFFBBF7D0),
  ),
  buttonConfig: const VoiceButtonConfig(
    buttonColor: Color(0xFF15803D),
  ),
)''',
      previewBuilder: (context, controller) => VVoiceMessageView(
        controller: controller,
        visualizerConfig: const VoiceVisualizerConfig(showVisualizer: false),
        colorConfig: const VoiceColorConfig(
          activeSliderColor: Color(0xFF15803D),
          notActiveSliderColor: Color(0xFFBBF7D0),
        ),
        containerConfig: const VoiceContainerConfig(
          backgroundColor: Color(0xFFF0FDF4),
          borderRadius: 18,
        ),
        buttonConfig: const VoiceButtonConfig(buttonColor: Color(0xFF15803D)),
        textConfig: const VoiceTextConfig(
          counterTextStyle: TextStyle(
            color: Color(0xFF14532D),
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ),
    VoiceShowcaseItem(
      id: 'signature-waveform',
      title: 'Signature waveform',
      description:
          'Provide deterministic bar heights when a message needs a stable, '
          'branded waveform instead of generated values.',
      category: VoiceShowcaseCategory.waveforms,
      accentColor: const Color(0xFF0369A1),
      properties: const ['Custom heights', 'Static bars', 'Deterministic'],
      code: r'''VVoiceMessageView(
  controller: controller,
  visualizerConfig: const VoiceVisualizerConfig(
    height: 44,
    barCount: 22,
    barSpacing: 2.5,
    minBarHeight: 5,
    useRandomHeights: false,
    enableBarAnimations: false,
    customBarHeights: [
      10, 18, 30, 22, 38, 16, 28, 42, 20, 34, 14,
      26, 40, 18, 32, 12, 24, 36, 20, 30, 16, 26,
    ],
  ),
)''',
      previewBuilder: (context, controller) => VVoiceMessageView(
        controller: controller,
        colorConfig: const VoiceColorConfig(
          activeSliderColor: Color(0xFF0369A1),
          notActiveSliderColor: Color(0xFFBAE6FD),
        ),
        visualizerConfig: const VoiceVisualizerConfig(
          height: 44,
          barCount: 22,
          barSpacing: 2.5,
          minBarHeight: 5,
          useRandomHeights: false,
          enableBarAnimations: false,
          customBarHeights: [
            10,
            18,
            30,
            22,
            38,
            16,
            28,
            42,
            20,
            34,
            14,
            26,
            40,
            18,
            32,
            12,
            24,
            36,
            20,
            30,
            16,
            26,
          ],
        ),
      ),
    ),
    VoiceShowcaseItem(
      id: 'animated-studio',
      title: 'Animated studio',
      description:
          'Increase density, height, and motion for a richer player used in '
          'media screens and prominent message previews.',
      category: VoiceShowcaseCategory.waveforms,
      accentColor: const Color(0xFF7E22CE),
      properties: const ['48 bars', 'Random heights', 'Playback animation'],
      code: r'''VVoiceMessageView(
  controller: controller,
  visualizerConfig: const VoiceVisualizerConfig(
    height: 52,
    barCount: 48,
    barSpacing: 1.25,
    minBarHeight: 6,
    useRandomHeights: true,
    enableBarAnimations: true,
  ),
  colorConfig: const VoiceColorConfig(
    activeSliderColor: Color(0xFF7E22CE),
  ),
)''',
      previewBuilder: (context, controller) => VVoiceMessageView(
        controller: controller,
        visualizerConfig: const VoiceVisualizerConfig(
          height: 52,
          barCount: 48,
          barSpacing: 1.25,
          minBarHeight: 6,
          useRandomHeights: true,
          enableBarAnimations: true,
        ),
        colorConfig: const VoiceColorConfig(
          activeSliderColor: Color(0xFF7E22CE),
          notActiveSliderColor: Color(0xFFE9D5FF),
        ),
        containerConfig: const VoiceContainerConfig(
          backgroundColor: Color(0xFFFAF5FF),
          borderRadius: 20,
          containerPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        textConfig: const VoiceTextConfig(
          counterTextStyle: TextStyle(
            color: Color(0xFF581C87),
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ),
    VoiceShowcaseItem(
      id: 'custom-controls',
      title: 'Custom controls',
      description:
          'Replace every playback state icon and tune its size and colors to '
          'match a product-specific control language.',
      category: VoiceShowcaseCategory.controls,
      accentColor: const Color(0xFFB45309),
      properties: const [
        'Play icon',
        'Pause icon',
        'Error icon',
        'Button size',
      ],
      code: r'''VVoiceMessageView(
  controller: controller,
  buttonConfig: const VoiceButtonConfig(
    playIcon: Icon(Icons.play_circle_fill_rounded,
        color: Color(0xFFB45309), size: 48),
    pauseIcon: Icon(Icons.pause_circle_filled_rounded,
        color: Color(0xFFB45309), size: 48),
    errorIcon: Icon(Icons.refresh_rounded,
        color: Color(0xFFB91C1C), size: 44),
    buttonColor: Color(0xFFB45309),
    buttonIconColor: Colors.white,
    buttonSize: 48,
  ),
)''',
      previewBuilder: (context, controller) => VVoiceMessageView(
        controller: controller,
        colorConfig: const VoiceColorConfig(
          activeSliderColor: Color(0xFFB45309),
          notActiveSliderColor: Color(0xFFFDE68A),
        ),
        buttonConfig: const VoiceButtonConfig(
          playIcon: Icon(
            Icons.play_circle_fill_rounded,
            color: Color(0xFFB45309),
            size: 48,
          ),
          pauseIcon: Icon(
            Icons.pause_circle_filled_rounded,
            color: Color(0xFFB45309),
            size: 48,
          ),
          errorIcon: Icon(
            Icons.refresh_rounded,
            color: Color(0xFFB91C1C),
            size: 44,
          ),
          buttonColor: Color(0xFFB45309),
          buttonIconColor: Colors.white,
          buttonSize: 48,
        ),
        textConfig: const VoiceTextConfig(
          timerTextTheme: TextTheme(
            bodySmall: TextStyle(
              color: Color(0xFF78350F),
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    ),
    VoiceShowcaseItem(
      id: 'speed-builder',
      title: 'Branded speed control',
      description:
          'Use the default styled speed pill or take over the complete speed '
          'widget with a builder while retaining tap behavior.',
      category: VoiceShowcaseCategory.controls,
      accentColor: const Color(0xFFBE123C),
      properties: const ['speedBuilder', 'Custom pill', 'Playback rates'],
      code: r'''VVoiceMessageView(
  controller: controller,
  speedConfig: VoiceSpeedConfig(
    speedButtonColor: const Color(0xFFBE123C),
    speedButtonTextColor: Colors.white,
    speedButtonBorderRadius: 999,
    speedButtonPadding: const EdgeInsets.symmetric(
      horizontal: 10,
      vertical: 6,
    ),
    speedBuilder: (speed) => SpeedPill(speed: speed),
  ),
)''',
      previewBuilder: (context, controller) => VVoiceMessageView(
        controller: controller,
        colorConfig: const VoiceColorConfig(
          activeSliderColor: Color(0xFFBE123C),
          notActiveSliderColor: Color(0xFFFECDD3),
        ),
        speedConfig: VoiceSpeedConfig(
          speedButtonColor: const Color(0xFFBE123C),
          speedButtonTextColor: Colors.white,
          speedButtonBorderRadius: 999,
          speedButtonPadding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 6,
          ),
          speedBuilder: (speed) => _ShowcaseSpeedPill(speed: speed),
        ),
      ),
    ),
    VoiceShowcaseItem(
      id: 'incoming-message',
      title: 'Incoming message',
      description:
          'Add an avatar and mic badge for listen status, then size both '
          'elements independently for a complete chat message treatment.',
      category: VoiceShowcaseCategory.messaging,
      accentColor: const Color(0xFF1D4ED8),
      properties: const ['Avatar', 'Mic badge', 'Listen status'],
      code: r'''VVoiceMessageView(
  controller: controller,
  avatarConfig: const VoiceAvatarConfig(
    userAvatar: ColoredBox(
      color: Color(0xFF1D4ED8),
      child: Icon(Icons.person_rounded, color: Colors.white),
    ),
    micIcon: Icon(Icons.mic_rounded, size: 15),
    avatarSize: 48,
    micIconSize: 15,
  ),
)''',
      previewBuilder: (context, controller) => VVoiceMessageView(
        controller: controller,
        colorConfig: const VoiceColorConfig(
          activeSliderColor: Color(0xFF1D4ED8),
          notActiveSliderColor: Color(0xFFBFDBFE),
        ),
        containerConfig: const VoiceContainerConfig(
          backgroundColor: Color(0xFFEFF6FF),
          borderRadius: 22,
        ),
        buttonConfig: const VoiceButtonConfig(
          useSimplePlayIcon: true,
          simpleIconSize: 32,
        ),
        avatarConfig: const VoiceAvatarConfig(
          userAvatar: ColoredBox(
            color: Color(0xFF1D4ED8),
            child: Icon(Icons.person_rounded, color: Colors.white, size: 30),
          ),
          micIcon: Icon(Icons.mic_rounded, color: Color(0xFF1D4ED8), size: 15),
          avatarSize: 48,
          micIconSize: 15,
        ),
        textConfig: const VoiceTextConfig(
          counterTextStyle: TextStyle(
            color: Color(0xFF1E3A8A),
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ),
    VoiceShowcaseItem(
      id: 'outgoing-message',
      title: 'Outgoing bubble',
      description:
          'Combine container padding, a simple playback icon, no speed '
          'control, and compact text for a sender-side message bubble.',
      category: VoiceShowcaseCategory.messaging,
      accentColor: const Color(0xFF0F766E),
      properties: const ['Bubble surface', 'Compact timer', 'No speed'],
      code: r'''VVoiceMessageView(
  controller: controller,
  containerConfig: const VoiceContainerConfig(
    backgroundColor: Color(0xFFCCFBF1),
    borderRadius: 20,
    containerPadding: EdgeInsets.all(14),
  ),
  buttonConfig: const VoiceButtonConfig(
    useSimplePlayIcon: true,
    simpleIconSize: 32,
  ),
  speedConfig: const VoiceSpeedConfig(showSpeedControl: false),
)''',
      previewBuilder: (context, controller) => VVoiceMessageView(
        controller: controller,
        colorConfig: const VoiceColorConfig(
          activeSliderColor: Color(0xFF0F766E),
          notActiveSliderColor: Color(0xFF5EEAD4),
        ),
        containerConfig: const VoiceContainerConfig(
          backgroundColor: Color(0xFFCCFBF1),
          borderRadius: 20,
          containerPadding: EdgeInsets.all(14),
        ),
        buttonConfig: const VoiceButtonConfig(
          useSimplePlayIcon: true,
          simpleIconSize: 32,
        ),
        speedConfig: const VoiceSpeedConfig(showSpeedControl: false),
        visualizerConfig: const VoiceVisualizerConfig(
          height: 34,
          barCount: 30,
          minBarHeight: 5,
        ),
        textConfig: const VoiceTextConfig(
          counterTextStyle: TextStyle(
            color: Color(0xFF134E4A),
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ),
  ];
}

class _ShowcaseSpeedPill extends StatelessWidget {
  const _ShowcaseSpeedPill({required this.speed});

  final String speed;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFFBE123C),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.speed_rounded, color: Colors.white, size: 14),
            const SizedBox(width: 4),
            Text(
              speed,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
