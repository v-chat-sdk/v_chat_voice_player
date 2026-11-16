part of '../home_view.dart';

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
