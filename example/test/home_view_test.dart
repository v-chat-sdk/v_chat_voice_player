import 'package:example_2/app/modules/home/models/voice_showcase_item.dart';
import 'package:example_2/main.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:v_chat_voice_player/v_chat_voice_player.dart';

import 'package:example_2/app/modules/home/views/widgets/voice_showcase_card.dart';

void main() {
  setUp(() {
    Get.testMode = true;
  });

  tearDown(Get.reset);

  test('showcase catalog covers every customization group', () {
    final catalog = buildVoiceShowcaseCatalog();

    expect(catalog, hasLength(9));
    for (final category in VoiceShowcaseCategory.values.skip(1)) {
      expect(
        catalog.any((item) => item.category == category),
        isTrue,
        reason: '${category.label} should have at least one example',
      );
    }

    final properties = catalog.expand((item) => item.properties).join(' ');
    expect(properties, contains('Custom heights'));
    expect(properties, contains('Error icon'));
    expect(properties, contains('speedBuilder'));
    expect(properties, contains('Avatar'));
  });

  testWidgets('category chips filter the live examples', (tester) async {
    tester.view.physicalSize = const Size(1200, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const VoicePlayerExampleApp());
    await tester.pumpAndSettle();

    expect(
      find.text('Build the voice player your product needs.'),
      findsOneWidget,
    );
    expect(find.text('Default player'), findsOneWidget);
    expect(find.text('Traditional slider'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('category-waveforms')));
    await tester.pumpAndSettle();

    expect(find.text('Traditional slider'), findsOneWidget);
    expect(find.text('Signature waveform'), findsOneWidget);
    expect(find.text('Default player'), findsNothing);
  });

  testWidgets('showcase has no layout exception on a narrow phone', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const VoicePlayerExampleApp());
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('category-all')),
      320,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.byKey(const ValueKey('category-all')), findsOneWidget);
  });

  testWidgets('every player recipe fits a narrow card', (tester) async {
    tester.view.physicalSize = const Size(375, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    for (final item in buildVoiceShowcaseCatalog()) {
      final controller = VVoiceMessageController(
        id: item.id,
        audioSrc: createShowcaseAudioSource(),
        maxDuration: const Duration(seconds: 42),
      );
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: VoiceShowcaseCard(item: item, controller: controller),
            ),
          ),
        ),
      );
      await tester.pump();

      expect(
        tester.takeException(),
        isNull,
        reason: '${item.title} must fit a phone-width card',
      );
    }
  });
}
