part of '../home_view.dart';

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
