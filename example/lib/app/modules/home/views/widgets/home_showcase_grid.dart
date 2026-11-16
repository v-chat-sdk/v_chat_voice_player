part of '../home_view.dart';

class _ShowcaseGrid extends StatelessWidget {
  const _ShowcaseGrid({required this.items, required this.controller});

  final List<VoiceShowcaseItem> items;
  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = 18.0;
        final columnCount = constraints.maxWidth >= 860 ? 2 : 1;
        final cardWidth =
            (constraints.maxWidth - gap * (columnCount - 1)) / columnCount;

        return AnimatedSize(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: Wrap(
            spacing: gap,
            runSpacing: gap,
            children: items
                .map(
                  (item) => SizedBox(
                    width: cardWidth,
                    child: VoiceShowcaseCard(
                      item: item,
                      controller: controller.getVoiceController(
                        id: item.id,
                        audioSource: createShowcaseAudioSource(),
                        maxDuration: const Duration(seconds: 42),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        );
      },
    );
  }
}
