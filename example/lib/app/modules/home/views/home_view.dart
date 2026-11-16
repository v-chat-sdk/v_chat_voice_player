// Copyright 2023, the hatemragab project author.
// All rights reserved. Use of this source code is governed by a
// MIT license that can be found in the LICENSE file.

import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import '../controllers/home_controller.dart';
import '../models/voice_showcase_item.dart';
import 'widgets/voice_showcase_card.dart';

part 'widgets/home_content_section.dart';
part 'widgets/home_hero.dart';
part 'widgets/home_hero_copy.dart';
part 'widgets/home_hero_feature.dart';
part 'widgets/home_hero_player_graphic.dart';
part 'widgets/home_section_heading.dart';
part 'widgets/home_category_filter.dart';
part 'widgets/home_showcase_grid.dart';
part 'widgets/home_audio_source_grid.dart';
part 'widgets/home_audio_source_card.dart';
part 'widgets/home_responsive_wrap.dart';
part 'widgets/home_footer.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key, required this.onThemeModeChanged});

  final ValueChanged<ThemeMode> onThemeModeChanged;

  @override
  HomeViewState createState() => HomeViewState();
}

class HomeViewState extends State<HomeView> {
  final HomeController controller = Get.find<HomeController>();
  late final List<VoiceShowcaseItem> _catalog;
  VoiceShowcaseCategory _selectedCategory = VoiceShowcaseCategory.all;

  @override
  void initState() {
    super.initState();
    _catalog = buildVoiceShowcaseCatalog();
  }

  Iterable<VoiceShowcaseItem> get _visibleItems {
    if (_selectedCategory == VoiceShowcaseCategory.all) return _catalog;
    return _catalog.where((item) => item.category == _selectedCategory);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.graphic_eq_rounded, size: 24),
            SizedBox(width: 10),
            Flexible(
              child: Text(
                'V Chat Voice Player',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => widget.onThemeModeChanged(
              isDark ? ThemeMode.light : ThemeMode.dark,
            ),
            tooltip: isDark ? 'Use light theme' : 'Use dark theme',
            icon: Icon(
              isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SelectionArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: _ContentSection(
                child: _Hero(catalogCount: _catalog.length),
              ),
            ),
            const SliverToBoxAdapter(
              child: _ContentSection(
                topPadding: 28,
                bottomPadding: 8,
                child: _SectionHeading(
                  eyebrow: 'LIVE PLAYGROUND',
                  title: 'Explore every player style',
                  description:
                      'Each preview is interactive. Choose a category, play the '
                      'same audio through different UIs, then open a card to '
                      'copy its exact Flutter configuration.',
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: _ContentSection(
                topPadding: 12,
                bottomPadding: 22,
                child: _CategoryFilter(
                  selectedCategory: _selectedCategory,
                  onSelected: (category) {
                    setState(() => _selectedCategory = category);
                  },
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: _ContentSection(
                bottomPadding: 40,
                child: _ShowcaseGrid(
                  items: _visibleItems.toList(growable: false),
                  controller: controller,
                ),
              ),
            ),
            const SliverToBoxAdapter(
              child: _ContentSection(
                topPadding: 8,
                bottomPadding: 18,
                child: _SectionHeading(
                  eyebrow: 'AUDIO INPUTS',
                  title: 'Use the source you already have',
                  description:
                      'The controller accepts remote URLs, local files, and '
                      'in-memory bytes through v_platform. This playground uses '
                      'a URL so every live preview works without bundled assets.',
                ),
              ),
            ),
            const SliverToBoxAdapter(
              child: _ContentSection(
                bottomPadding: 48,
                child: _AudioSourceGrid(),
              ),
            ),
            const SliverToBoxAdapter(child: _Footer()),
          ],
        ),
      ),
    );
  }
}
