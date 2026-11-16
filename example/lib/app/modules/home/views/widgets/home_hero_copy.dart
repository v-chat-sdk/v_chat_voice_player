part of '../home_view.dart';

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
