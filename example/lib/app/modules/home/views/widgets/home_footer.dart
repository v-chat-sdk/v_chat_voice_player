part of '../home_view.dart';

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
