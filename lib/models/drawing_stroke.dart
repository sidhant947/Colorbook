import 'package:material_ui/material_ui.dart';

enum ToolType {
  marker,
  glitter,
  hearts,
  brush,
  pencil,
  eraser,
}

class MagicParticle {
  Offset position;
  Offset velocity;
  Color color;
  double size;
  double life;
  double maxLife;
  double rotation;
  int shapeType;

  MagicParticle({
    required this.position,
    required this.velocity,
    required this.color,
    required this.size,
    required this.life,
    required this.maxLife,
    required this.rotation,
    this.shapeType = 0,
  });
}

class DrawingStroke {
  final List<Offset> points;
  final Color color;
  final double strokeWidth;
  final ToolType toolType;
  final bool isRainbow;

  const DrawingStroke({
    required this.points,
    required this.color,
    required this.strokeWidth,
    required this.toolType,
    this.isRainbow = false,
  });

  DrawingStroke copyWith({
    List<Offset>? points,
    Color? color,
    double? strokeWidth,
    ToolType? toolType,
    bool? isRainbow,
  }) {
    return DrawingStroke(
      points: points ?? this.points,
      color: color ?? this.color,
      strokeWidth: strokeWidth ?? this.strokeWidth,
      toolType: toolType ?? this.toolType,
      isRainbow: isRainbow ?? this.isRainbow,
    );
  }
}
