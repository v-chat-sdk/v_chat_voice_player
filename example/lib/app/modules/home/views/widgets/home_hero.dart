part of '../home_view.dart';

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
