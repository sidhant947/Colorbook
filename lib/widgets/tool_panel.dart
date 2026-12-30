import 'package:material_ui/material_ui.dart';
import '../models/drawing_stroke.dart';

class ToolPanel extends StatelessWidget {
  final ToolType currentTool;
  final ValueChanged<ToolType> onToolSelected;
  final Axis direction;

  const ToolPanel({
    super.key,
    required this.currentTool,
    required this.onToolSelected,
    this.direction = Axis.vertical,
  });

  @override
  Widget build(BuildContext context) {
    final isHorizontal = direction == Axis.horizontal;
    final items = [
      _buildToolItem(tool: ToolType.marker, child: _buildMarkerGraphic(), isHorizontal: isHorizontal),
      SizedBox(width: isHorizontal ? 6 : 0, height: isHorizontal ? 0 : 6),
      _buildToolItem(tool: ToolType.glitter, child: _buildGlitterGraphic(), isHorizontal: isHorizontal),
      SizedBox(width: isHorizontal ? 6 : 0, height: isHorizontal ? 0 : 6),
      _buildToolItem(tool: ToolType.hearts, child: _buildHeartsGraphic(), isHorizontal: isHorizontal),
      SizedBox(width: isHorizontal ? 6 : 0, height: isHorizontal ? 0 : 6),
      _buildToolItem(tool: ToolType.brush, child: _buildBrushGraphic(), isHorizontal: isHorizontal),
      SizedBox(width: isHorizontal ? 6 : 0, height: isHorizontal ? 0 : 6),
      _buildToolItem(tool: ToolType.pencil, child: _buildPencilGraphic(), isHorizontal: isHorizontal),
      SizedBox(width: isHorizontal ? 6 : 0, height: isHorizontal ? 0 : 6),
      _buildToolItem(tool: ToolType.eraser, child: _buildEraserGraphic(), isHorizontal: isHorizontal),
    ];

    return Container(
      width: isHorizontal ? double.infinity : 90,
      padding: EdgeInsets.symmetric(
        vertical: isHorizontal ? 6 : 8,
        horizontal: isHorizontal ? 8 : 6,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF9EE),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFFFFE0B2),
          width: 3.5,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x22000000),
            blurRadius: 12,
            offset: Offset(2, 4),
          ),
        ],
      ),
      child: SingleChildScrollView(
        scrollDirection: direction,
        child: isHorizontal
            ? Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: items)
            : Column(mainAxisSize: MainAxisSize.min, children: items),
      ),
    );
  }

  Widget _buildToolItem({
    required ToolType tool,
    required Widget child,
    required bool isHorizontal,
  }) {
    final isSelected = currentTool == tool;

    return GestureDetector(
      onTap: () => onToolSelected(tool),
      child: AnimatedScale(
        duration: const Duration(milliseconds: 160),
        scale: isSelected ? 1.1 : 1.0,
        curve: Curves.easeOutBack,
        child: SizedBox(
          width: isHorizontal ? 54 : 68,
          height: 44,
          child: Center(child: child),
        ),
      ),
    );
  }

  Widget _buildToolBadge({
    required ToolType tool,
    required Color background,
    required Color border,
    required Widget child,
  }) {
    final isSelected = currentTool == tool;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      width: 52,
      height: 38,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isSelected ? const Color(0xFFFFB703) : border,
          width: isSelected ? 3.2 : 1.8,
        ),
        boxShadow: [
          BoxShadow(
            color: isSelected ? Colors.orange.withAlpha(90) : const Color(0x18000000),
            blurRadius: isSelected ? 7 : 3,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(child: child),
    );
  }

  Widget _buildMarkerGraphic() {
    return _buildToolBadge(
      tool: ToolType.marker,
      background: const Color(0xFFFFE5EC),
      border: const Color(0xFFFF85A1),
      child: const Icon(
        Icons.border_color_rounded,
        color: Color(0xFFE60067),
        size: 24,
      ),
    );
  }

  Widget _buildGlitterGraphic() {
    return _buildToolBadge(
      tool: ToolType.glitter,
      background: const Color(0xFFF3E8FF),
      border: const Color(0xFFC084FC),
      child: const Icon(
        Icons.auto_awesome_rounded,
        color: Color(0xFFFF9E00),
        size: 26,
      ),
    );
  }

  Widget _buildHeartsGraphic() {
    return _buildToolBadge(
      tool: ToolType.hearts,
      background: const Color(0xFFFFD1DC),
      border: const Color(0xFFFF6B9D),
      child: const Icon(
        Icons.favorite_rounded,
        color: Color(0xFFFF1493),
        size: 25,
      ),
    );
  }

  Widget _buildBrushGraphic() {
    return _buildToolBadge(
      tool: ToolType.brush,
      background: const Color(0xFFD8F8EE),
      border: const Color(0xFF06D6A0),
      child: const Icon(
        Icons.brush_rounded,
        color: Color(0xFF059669),
        size: 25,
      ),
    );
  }

  Widget _buildPencilGraphic() {
    return _buildToolBadge(
      tool: ToolType.pencil,
      background: const Color(0xFFFFF3CD),
      border: const Color(0xFFFFB703),
      child: const Icon(
        Icons.edit_rounded,
        color: Color(0xFFE85D04),
        size: 25,
      ),
    );
  }

  Widget _buildEraserGraphic() {
    return _buildToolBadge(
      tool: ToolType.eraser,
      background: const Color(0xFFE3F2FD),
      border: const Color(0xFF64B5F6),
      child: Container(
        width: 34,
        height: 20,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(7),
          border: Border.all(color: const Color(0xFF455A64), width: 1.5),
        ),
        child: Row(
          children: [
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Color(0xFFFF8FAB),
                  borderRadius: BorderRadius.horizontal(left: Radius.circular(5)),
                ),
              ),
            ),
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Color(0xFF64B5F6),
                  borderRadius: BorderRadius.horizontal(right: Radius.circular(5)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
