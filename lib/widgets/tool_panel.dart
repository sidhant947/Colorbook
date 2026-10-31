import 'package:flutter/material.dart';
import '../models/drawing_stroke.dart';

class ToolPanel extends StatelessWidget {
  final ToolType currentTool;
  final ValueChanged<ToolType> onToolSelected;

  const ToolPanel({
    super.key,
    required this.currentTool,
    required this.onToolSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 90,
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF9EE),
            borderRadius: BorderRadius.circular(26),
            border: Border.all(
              color: const Color(0xFFFFE0B2),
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
              _buildToolItem(
                tool: ToolType.marker,
                child: _buildMarkerGraphic(),
              ),
              const SizedBox(height: 6),
              _buildToolItem(
                tool: ToolType.glitter,
                child: _buildGlitterGraphic(),
              ),
              const SizedBox(height: 6),
              _buildToolItem(
                tool: ToolType.hearts,
                child: _buildHeartsGraphic(),
              ),
              const SizedBox(height: 6),
              _buildToolItem(
                tool: ToolType.brush,
                child: _buildBrushGraphic(),
              ),
              const SizedBox(height: 6),
              _buildToolItem(
                tool: ToolType.pencil,
                child: _buildPencilGraphic(),
              ),
              const SizedBox(height: 6),
              _buildToolItem(
                tool: ToolType.eraser,
                child: _buildEraserGraphic(),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 24.0),
          child: CustomPaint(
            size: const Size(9, 14),
            painter: _PointerPainter(),
          ),
        ),
      ],
    );
  }

  Widget _buildToolItem({
    required ToolType tool,
    required Widget child,
  }) {
    final isSelected = currentTool == tool;

    return GestureDetector(
      onTap: () => onToolSelected(tool),
      child: AnimatedScale(
        duration: const Duration(milliseconds: 160),
        scale: isSelected ? 1.08 : 1.0,
        curve: Curves.easeOutBack,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: 76,
          height: 44,
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFFFF275).withAlpha(140) : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isSelected ? const Color(0xFFFFB703) : Colors.transparent,
              width: 3.0,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.orange.withAlpha(70),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Center(child: child),
        ),
      ),
    );
  }

  Widget _buildMarkerGraphic() {
    return Container(
      width: 68,
      height: 34,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0x33000000), width: 1.2),
        gradient: const LinearGradient(
          colors: [
            Color(0xFFFF0055),
            Color(0xFFFF7A00),
            Color(0xFFFFDD00),
            Color(0xFF00E5FF),
            Color(0xFF9D4EDD),
          ],
        ),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 3,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 14,
            decoration: const BoxDecoration(
              color: Color(0xFFFF0055),
              borderRadius: BorderRadius.horizontal(left: Radius.circular(8)),
            ),
          ),
          Container(
            width: 4,
            color: const Color(0xFF495057),
          ),
          const Spacer(),
          Container(
            width: 10,
            decoration: const BoxDecoration(
              color: Color(0xFF343A40),
              borderRadius: BorderRadius.horizontal(right: Radius.circular(8)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlitterGraphic() {
    return Container(
      width: 68,
      height: 34,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0x33000000), width: 1.2),
        gradient: const LinearGradient(
          colors: [
            Color(0xFFFF99C8),
            Color(0xFFFCF6BD),
            Color(0xFFD0F4DE),
            Color(0xFFA9DEF9),
            Color(0xFFE4C1F9),
          ],
        ),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 3,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: const Center(
        child: Icon(Icons.auto_awesome, color: Color(0xFFFFB703), size: 22),
      ),
    );
  }

  Widget _buildHeartsGraphic() {
    return Container(
      width: 68,
      height: 34,
      decoration: BoxDecoration(
        color: const Color(0xFFFFD1DC),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFFF85A1), width: 1.2),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 3,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Icon(Icons.favorite, color: Color(0xFFFF1493), size: 13),
          Icon(Icons.favorite, color: Color(0xFFFF4081), size: 16),
          Icon(Icons.favorite, color: Color(0xFFFF1493), size: 13),
        ],
      ),
    );
  }

  Widget _buildBrushGraphic() {
    return Container(
      width: 68,
      height: 34,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0x33000000), width: 1.2),
        gradient: const LinearGradient(
          colors: [
            Color(0xFFFF0055),
            Color(0xFFFFB703),
            Color(0xFF06D6A0),
            Color(0xFF118AB2),
          ],
        ),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 3,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 14,
            decoration: const BoxDecoration(
              color: Color(0xFFFFB703),
              borderRadius: BorderRadius.horizontal(left: Radius.circular(8)),
            ),
          ),
          Container(
            width: 6,
            color: const Color(0xFFCED4DA),
          ),
          const Spacer(),
          Container(
            width: 18,
            decoration: const BoxDecoration(
              color: Color(0xFFD4A373),
              borderRadius: BorderRadius.horizontal(right: Radius.circular(8)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPencilGraphic() {
    return Container(
      width: 68,
      height: 34,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0x33000000), width: 1.2),
        gradient: const LinearGradient(
          colors: [
            Color(0xFFFF0055),
            Color(0xFFFF7A00),
            Color(0xFFFFDD00),
            Color(0xFF00E5FF),
          ],
        ),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 3,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 14,
            decoration: const BoxDecoration(
              color: Color(0xFFFFD166),
              borderRadius: BorderRadius.horizontal(left: Radius.circular(8)),
            ),
            child: const Center(
              child: Icon(Icons.change_history_rounded, size: 12, color: Color(0xFF212529)),
            ),
          ),
          const Spacer(),
          Container(
            width: 8,
            decoration: const BoxDecoration(
              color: Color(0xFFFF8FAB),
              borderRadius: BorderRadius.horizontal(right: Radius.circular(8)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEraserGraphic() {
    return Container(
      width: 68,
      height: 32,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFCFD8DC), width: 1.5),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 3,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFFF8F9FA),
                borderRadius: BorderRadius.horizontal(left: Radius.circular(10)),
              ),
            ),
          ),
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFF90CAF9),
                borderRadius: BorderRadius.horizontal(right: Radius.circular(10)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PointerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFFE0B2)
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
