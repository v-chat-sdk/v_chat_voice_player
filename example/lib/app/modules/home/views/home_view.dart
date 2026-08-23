// Copyright 2023, the hatemragab project author.
// All rights reserved. Use of this source code is governed by a
// MIT license that can be found in the LICENSE file.

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/home_controller.dart';
import '../models/voice_showcase_item.dart';
import 'widgets/voice_showcase_card.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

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
            onPressed: () =>
                Get.changeThemeMode(isDark ? ThemeMode.light : ThemeMode.dark),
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

class _ContentSection extends StatelessWidget {
  const _ContentSection({
    required this.child,
    this.topPadding = 0,
    this.bottomPadding = 0,
  });

  final Widget child;
  final double topPadding;
  final double bottomPadding;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontalPadding = constraints.maxWidth >= 900 ? 32.0 : 16.0;
        return Padding(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            topPadding,
            horizontalPadding,
            bottomPadding,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1180),
              child: child,
            ),
          ),
        );
      },
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.catalogCount});

  final int catalogCount;

  @override
  Widget build(BuildContext context) {
    final isCompact = MediaQuery.sizeOf(context).width < 720;

    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: EdgeInsets.all(isCompact ? 24 : 42),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0F172A), Color(0xFF134E4A)],
        ),
        borderRadius: BorderRadius.circular(isCompact ? 24 : 32),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withValues(alpha: 0.18),
            blurRadius: 32,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: isCompact
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _HeroCopy(catalogCount: catalogCount),
                const SizedBox(height: 28),
                const _HeroPlayerGraphic(),
              ],
            )
          : Row(
              children: [
                Expanded(flex: 6, child: _HeroCopy(catalogCount: catalogCount)),
                const SizedBox(width: 40),
                const Expanded(flex: 4, child: _HeroPlayerGraphic()),
              ],
            ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy({required this.catalogCount});

  final int catalogCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
          ),
          child: const Text(
            'FLUTTER PACKAGE SHOWCASE',
            style: TextStyle(
              color: Color(0xFF99F6E4),
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'Build the voice player your product needs.',
          style: theme.textTheme.displaySmall?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            height: 1.08,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Compare $catalogCount production-ready UI recipes, interact with '
          'every preview, and copy the configuration that fits your chat, '
          'social, or media experience.',
          style: theme.textTheme.bodyLarge?.copyWith(
            color: const Color(0xFFCBD5E1),
            height: 1.55,
          ),
        ),
        const SizedBox(height: 24),
        const Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _HeroFeature(icon: Icons.devices_rounded, label: '6 platforms'),
            _HeroFeature(icon: Icons.tune_rounded, label: '7 config APIs'),
            _HeroFeature(icon: Icons.layers_outlined, label: '3 source types'),
          ],
        ),
      ],
    );
  }
}

class _HeroFeature extends StatelessWidget {
  const _HeroFeature({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: const Color(0xFF5EEAD4), size: 18),
          const SizedBox(width: 7),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroPlayerGraphic extends StatelessWidget {
  const _HeroPlayerGraphic();

  static const _barHeights = <double>[
    20,
    36,
    54,
    30,
    64,
    42,
    72,
    48,
    60,
    34,
    52,
    26,
  ];

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Decorative voice waveform preview',
      image: true,
      child: ExcludeSemantics(
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.09),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: const BoxDecoration(
                      color: Color(0xFF2DD4BF),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.play_arrow_rounded,
                      color: Color(0xFF042F2E),
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: SizedBox(
                      height: 74,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: _barHeights
                            .map(
                              (height) => Container(
                                width: 5,
                                height: height,
                                decoration: BoxDecoration(
                                  color: height > 48
                                      ? const Color(0xFF5EEAD4)
                                      : const Color(0xFF64748B),
                                  borderRadius: BorderRadius.circular(99),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Row(
                children: [
                  Text(
                    '00:42',
                    style: TextStyle(
                      color: Color(0xFFCBD5E1),
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                  Spacer(),
                  Text(
                    '1.00x',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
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

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.eyebrow,
    required this.title,
    required this.description,
  });

  final String eyebrow;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 760),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            eyebrow,
            style: theme.textTheme.labelMedium?.copyWith(
              color: colors.primary,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 8),
          Text(title, style: theme.textTheme.headlineMedium),
          const SizedBox(height: 10),
          Text(
            description,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: colors.onSurfaceVariant,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryFilter extends StatelessWidget {
  const _CategoryFilter({
    required this.selectedCategory,
    required this.onSelected,
  });

  final VoiceShowcaseCategory selectedCategory;
  final ValueChanged<VoiceShowcaseCategory> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: VoiceShowcaseCategory.values.map((category) {
        final isSelected = category == selectedCategory;
        return ChoiceChip(
          key: ValueKey('category-${category.name}'),
          selected: isSelected,
          onSelected: (_) => onSelected(category),
          avatar: Icon(
            category.icon,
            size: 18,
            color: isSelected
                ? colors.onSecondaryContainer
                : colors.onSurfaceVariant,
          ),
          label: Text(
            category.label,
            style: TextStyle(
              color: isSelected
                  ? colors.onSecondaryContainer
                  : colors.onSurface,
            ),
          ),
        );
      }).toList(),
    );
  }
}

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

class _AudioSourceGrid extends StatelessWidget {
  const _AudioSourceGrid();

  @override
  Widget build(BuildContext context) {
    return const _ResponsiveWrap(
      minItemWidth: 260,
      children: [
        _AudioSourceCard(
          icon: Icons.cloud_download_outlined,
          title: 'Remote URL',
          description: 'Stream or cache an audio file from your API or CDN.',
          code: "VPlatformFile.fromUrl(\n  networkUrl: audioUrl,\n)",
        ),
        _AudioSourceCard(
          icon: Icons.folder_open_outlined,
          title: 'Local file',
          description: 'Play a recording or cached file already on the device.',
          code: "VPlatformFile.fromPath(\n  fileLocalPath: file.path,\n)",
        ),
        _AudioSourceCard(
          icon: Icons.memory_rounded,
          title: 'In-memory bytes',
          description:
              'Create a source directly from bytes. Seeking is not available.',
          code:
              "VPlatformFile.fromBytes(\n  bytes: audioBytes,\n  name: 'audio.mp3',\n)",
        ),
      ],
    );
  }
}

class _AudioSourceCard extends StatelessWidget {
  const _AudioSourceCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.code,
  });

  final IconData icon;
  final String title;
  final String description;
  final String code;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: colors.primary, size: 26),
          const SizedBox(height: 14),
          Text(title, style: theme.textTheme.titleMedium),
          const SizedBox(height: 6),
          Text(
            description,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF0F172A),
              borderRadius: BorderRadius.circular(12),
            ),
            child: SelectableText(
              code,
              style: const TextStyle(
                color: Color(0xFFE2E8F0),
                fontFamily: 'monospace',
                fontSize: 12,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ResponsiveWrap extends StatelessWidget {
  const _ResponsiveWrap({required this.children, required this.minItemWidth});

  final List<Widget> children;
  final double minItemWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = 16.0;
        final maxColumns = (constraints.maxWidth / minItemWidth).floor();
        final columns = maxColumns.clamp(1, children.length);
        final width = (constraints.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: children
              .map((child) => SizedBox(width: width, child: child))
              .toList(),
        );
      },
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
      color: colors.surfaceContainerHigh,
      child: Column(
        children: [
          Icon(Icons.graphic_eq_rounded, color: colors.primary, size: 30),
          const SizedBox(height: 10),
          Text(
            'One controller. Every visual style.',
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: 5),
          Text(
            'Tap a player to test it, or tap its card to inspect the code.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
