import 'package:flutter/material.dart';

class ColorPanel extends StatelessWidget {
  final Color currentColor;
  final bool isRainbow;
  final ValueChanged<Color> onColorSelected;
  final VoidCallback onRainbowSelected;

  const ColorPanel({
    super.key,
    required this.currentColor,
    required this.isRainbow,
    required this.onColorSelected,
    required this.onRainbowSelected,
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

  static const List<Color> paletteGrid = [
    Color(0xFFFFFFFF),
    Color(0xFFF8F9FA),
    Color(0xFFE9ECEF),
    Color(0xFFDEE2E6),
    Color(0xFFCED4DA),
    Color(0xFFADB5BD),
    Color(0xFF6C757D),
    Color(0xFF495057),
    Color(0xFFFFE5EC),
    Color(0xFFFFC2D1),
    Color(0xFFFFB3C6),
    Color(0xFFFF8FAB),
    Color(0xFFFB6F92),
    Color(0xFFFF4D6D),
    Color(0xFFC9184A),
    Color(0xFF800F2F),
    Color(0xFFFFF0EB),
    Color(0xFFFFE0D6),
    Color(0xFFFFCAB8),
    Color(0xFFFFB59E),
    Color(0xFFFF9E7D),
    Color(0xFFFF8555),
    Color(0xFFFA5E24),
    Color(0xFFBF360C),
    Color(0xFFFEFCE8),
    Color(0xFFFEF9C3),
    Color(0xFFFEF08A),
    Color(0xFFFDE047),
    Color(0xFFFACC15),
    Color(0xFFEAB308),
    Color(0xFFCA8A04),
    Color(0xFFA16207),
    Color(0xFFECFDF5),
    Color(0xFFD1FAE5),
    Color(0xFFA7F3D0),
    Color(0xFF6EE7B7),
    Color(0xFF34D399),
    Color(0xFF10B981),
    Color(0xFF059669),
    Color(0xFF047857),
    Color(0xFFF0FDF4),
    Color(0xFFDCFCE7),
    Color(0xFFBBF7D0),
    Color(0xFF86EFAC),
    Color(0xFF4ADE80),
    Color(0xFF22C55E),
    Color(0xFF16A34A),
    Color(0xFF15803D),
    Color(0xFFECFEFF),
    Color(0xFFCFFAFE),
    Color(0xFFA5F3FC),
    Color(0xFF67E8F9),
    Color(0xFF22D3EE),
    Color(0xFF06B6D4),
    Color(0xFF0891B2),
    Color(0xFF0E7490),
    Color(0xFFEFF6FF),
    Color(0xFFDBEAFE),
    Color(0xFFBFDBFE),
    Color(0xFF93C5FD),
    Color(0xFF60A5FA),
    Color(0xFF3B82F6),
    Color(0xFF2563EB),
    Color(0xFF1D4ED8),
    Color(0xFFFAF5FF),
    Color(0xFFF3E8FF),
    Color(0xFFE9D5FF),
    Color(0xFFD8B4FE),
    Color(0xFFC084FC),
    Color(0xFFA855F7),
    Color(0xFF9333EA),
    Color(0xFF7E22CE),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 380,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFDF7),
            borderRadius: BorderRadius.circular(26),
            border: Border.all(
              color: const Color(0xFFFFE5B4),
              width: 3.5,
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x33000000),
                blurRadius: 16,
                offset: Offset(-3, 6),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ...topColors.map((c) => _buildSwatch(
                        color: c,
                        isSelected: !isRainbow && currentColor == c,
                        onTap: () => onColorSelected(c),
                        size: 38,
                      )),
                  _buildRainbowSwatch(size: 38),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                height: 2.0,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFECB3),
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 220,
                child: GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  itemCount: paletteGrid.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 8,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemBuilder: (context, index) {
                    final color = paletteGrid[index];
                    final isSelected = !isRainbow && currentColor == color;
                    return _buildSwatch(
                      color: color,
                      isSelected: isSelected,
                      onTap: () => onColorSelected(color),
                      size: 34,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 24.0),
          child: CustomPaint(
            size: const Size(10, 16),
            painter: _ColorPointerPainter(),
          ),
        ),
      ],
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

class _ColorPointerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFFE5B4)
      ..style = PaintingStyle.fill;
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, size.height / 2)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
