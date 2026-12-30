import 'package:material_ui/material_ui.dart';

class ColorPanel extends StatelessWidget {
  final Color currentColor;
  final bool isRainbow;
  final ValueChanged<Color> onColorSelected;
  final VoidCallback onRainbowSelected;
  final Axis direction;

  const ColorPanel({
    super.key,
    required this.currentColor,
    required this.isRainbow,
    required this.onColorSelected,
    required this.onRainbowSelected,
    this.direction = Axis.vertical,
  });

  static const List<Color> topColors = [
    Color(0xFF2B2D42),
    Color(0xFFEF233C),
    Color(0xFFFF7B00),
    Color(0xFFFFD166),
    Color(0xFF06D6A0),
    Color(0xFF118AB2),
    Color(0xFFFF007F),
  ];

  @override
  Widget build(BuildContext context) {
    final isHorizontal = direction == Axis.horizontal;
    final swatchSize = isHorizontal ? 38.0 : 44.0;
    final swatches = [
      ...topColors.map((c) => _buildSwatch(
            color: c,
            isSelected: !isRainbow && currentColor == c,
            onTap: () => onColorSelected(c),
            size: swatchSize,
          )),
      _buildRainbowSwatch(size: swatchSize),
    ];

    return Container(
      width: isHorizontal ? double.infinity : 116,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFDF7),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFFFFE5B4),
          width: 3.5,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x22000000),
            blurRadius: 12,
            offset: Offset(-2, 4),
          ),
        ],
      ),
      child: isHorizontal
          ? SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: swatches
                    .map((s) => Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 3),
                          child: s,
                        ))
                    .toList(),
              ),
            )
          : SingleChildScrollView(
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: swatches,
              ),
            ),
    );
  }

  Widget _buildSwatch({
    required Color color,
    required bool isSelected,
    required VoidCallback onTap,
    required double size,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedScale(
        duration: const Duration(milliseconds: 140),
        scale: isSelected ? 1.08 : 1.0,
        curve: Curves.easeOutBack,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(size * 0.32),
            border: Border.all(
              color: isSelected
                  ? const Color(0xFFFFB703)
                  : const Color(0x22000000),
              width: isSelected ? 3.5 : 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: isSelected ? Colors.orange.withAlpha(90) : Colors.black.withAlpha(20),
                blurRadius: isSelected ? 6 : 3,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: size * 0.45,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(size * 0.28),
                    ),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.white.withAlpha(140),
                        Colors.white.withAlpha(0),
                      ],
                    ),
                  ),
                ),
              ),
              if (isSelected)
                Center(
                  child: Icon(
                    Icons.check_rounded,
                    color: color.computeLuminance() > 0.55 ? Colors.black87 : Colors.white,
                    size: size * 0.65,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRainbowSwatch({required double size}) {
    return GestureDetector(
      onTap: onRainbowSelected,
      child: AnimatedScale(
        duration: const Duration(milliseconds: 140),
        scale: isRainbow ? 1.08 : 1.0,
        curve: Curves.easeOutBack,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(size * 0.32),
            border: Border.all(
              color: isRainbow ? const Color(0xFFFFB703) : const Color(0x33000000),
              width: isRainbow ? 3.5 : 1.2,
            ),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFFF0055),
                Color(0xFFFF7A00),
                Color(0xFFFFDD00),
                Color(0xFF00E5FF),
                Color(0xFF9D4EDD),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: isRainbow ? Colors.orange.withAlpha(100) : Colors.black.withAlpha(25),
                blurRadius: isRainbow ? 6 : 3,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: size * 0.45,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(size * 0.28),
                    ),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.white.withAlpha(150),
                        Colors.white.withAlpha(0),
                      ],
                    ),
                  ),
                ),
              ),
              if (isRainbow)
                Center(
                  child: Icon(
                    Icons.check_rounded,
                    color: Colors.white,
                    size: size * 0.65,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
