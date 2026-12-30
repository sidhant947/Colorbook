import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../models/drawing_stroke.dart';

class DrawingCanvasPainter extends CustomPainter {
  final List<DrawingStroke> strokes;
  final DrawingStroke? currentStroke;
  final List<MagicParticle> particles;

  const DrawingCanvasPainter({
    required this.strokes,
    this.currentStroke,
    this.particles = const [],
  });

  @override
  void paint(Canvas canvas, Size size) {
    for (final stroke in strokes) {
      _drawStroke(canvas, stroke);
    }
    if (currentStroke != null) {
      _drawStroke(canvas, currentStroke!);
    }
    _drawParticles(canvas);
  }

  void _drawStroke(Canvas canvas, DrawingStroke stroke) {
    if (stroke.points.isEmpty) return;

    if (stroke.toolType == ToolType.eraser) {
      final paint = Paint()
        ..color = Colors.white
        ..strokeWidth = stroke.strokeWidth
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke;

      if (stroke.points.length == 1) {
        canvas.drawCircle(stroke.points.first, stroke.strokeWidth / 2, Paint()..color = Colors.white);
        return;
      }

      final path = Path()..moveTo(stroke.points.first.dx, stroke.points.first.dy);
      for (var i = 1; i < stroke.points.length; i++) {
        path.lineTo(stroke.points[i].dx, stroke.points[i].dy);
      }
      canvas.drawPath(path, paint);
      return;
    }

    if (stroke.toolType == ToolType.hearts) {
      final heartPaint = Paint()..style = PaintingStyle.fill;
      double accumulatedDist = 0;
      final startColor = stroke.isRainbow ? const Color(0xFFFF007F) : stroke.color;
      heartPaint.color = startColor;
      _drawHeart(canvas, stroke.points.first, stroke.strokeWidth * 1.3, heartPaint, 0);

      for (var i = 0; i < stroke.points.length - 1; i++) {
        final p1 = stroke.points[i];
        final p2 = stroke.points[i + 1];
        accumulatedDist += (p2 - p1).distance;
        final step = math.max(stroke.strokeWidth * 2.2, 26.0);
        if (accumulatedDist >= step) {
          accumulatedDist = 0;
          final color = stroke.isRainbow
              ? HSVColor.fromAHSV(1.0, (i * 22.0) % 360.0, 0.95, 1.0).toColor()
              : stroke.color;
          heartPaint.color = color;
          final angle = math.sin(i * 0.5) * 0.35;
          _drawHeart(canvas, p2, stroke.strokeWidth * 1.3, heartPaint, angle);
        }
      }
      return;
    }

    if (stroke.toolType == ToolType.glitter) {
      final linePaint = Paint()
        ..color = (stroke.isRainbow ? const Color(0xFFFFD700) : stroke.color).withAlpha(160)
        ..strokeWidth = stroke.strokeWidth
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke;

      if (stroke.points.length == 1) {
        canvas.drawCircle(stroke.points.first, stroke.strokeWidth / 2, linePaint);
      } else {
        final path = Path()..moveTo(stroke.points.first.dx, stroke.points.first.dy);
        for (var i = 1; i < stroke.points.length; i++) {
          path.lineTo(stroke.points[i].dx, stroke.points[i].dy);
        }
        canvas.drawPath(path, linePaint);
      }

      final starPaint = Paint()..style = PaintingStyle.fill;
      for (var i = 0; i < stroke.points.length; i += 2) {
        final pt = stroke.points[i];
        final color = stroke.isRainbow
            ? HSVColor.fromAHSV(1.0, (i * 18.0) % 360.0, 1.0, 1.0).toColor()
            : Colors.amberAccent;
        starPaint.color = color;
        _drawSparkle(canvas, pt, stroke.strokeWidth * 1.1, starPaint, (i * 0.4) % math.pi);
      }
      return;
    }

    if (stroke.isRainbow) {
      if (stroke.points.length == 1) {
        final paint = Paint()
          ..color = const Color(0xFFFF0055)
          ..style = PaintingStyle.fill;
        canvas.drawCircle(stroke.points.first, stroke.strokeWidth / 2, paint);
        return;
      }

      for (var i = 0; i < stroke.points.length - 1; i++) {
        final p1 = stroke.points[i];
        final p2 = stroke.points[i + 1];
        final segColor = HSVColor.fromAHSV(1.0, (i * 10.0) % 360.0, 0.95, 1.0).toColor();
        final segPaint = Paint()
          ..color = stroke.toolType == ToolType.marker ? segColor.withAlpha(120) : segColor
          ..strokeWidth = stroke.strokeWidth
          ..strokeCap = stroke.toolType == ToolType.marker ? StrokeCap.square : StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..style = PaintingStyle.stroke;
        canvas.drawLine(p1, p2, segPaint);
      }
      return;
    }

    final paint = Paint()
      ..color = stroke.toolType == ToolType.marker
          ? stroke.color.withAlpha(110)
          : stroke.color
      ..strokeWidth = stroke.strokeWidth
      ..strokeCap = stroke.toolType == ToolType.marker ? StrokeCap.square : StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    if (stroke.points.length == 1) {
      final dotPaint = Paint()
        ..color = paint.color
        ..style = PaintingStyle.fill;
      canvas.drawCircle(stroke.points.first, stroke.strokeWidth / 2, dotPaint);
      return;
    }

    final path = Path()..moveTo(stroke.points.first.dx, stroke.points.first.dy);
    for (var i = 1; i < stroke.points.length; i++) {
      path.lineTo(stroke.points[i].dx, stroke.points[i].dy);
    }
    canvas.drawPath(path, paint);
  }

  void _drawHeart(Canvas canvas, Offset center, double size, Paint paint, double angle) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    if (angle != 0) {
      canvas.rotate(angle);
    }
    final path = Path();
    final width = size * 1.3;
    final height = size * 1.3;
    path.moveTo(0, height * 0.35);
    path.cubicTo(
      -width * 0.6,
      -height * 0.45,
      -width * 0.6,
      -height * 0.95,
      0,
      -height * 0.45,
    );
    path.cubicTo(
      width * 0.6,
      -height * 0.95,
      width * 0.6,
      -height * 0.45,
      0,
      height * 0.35,
    );
    canvas.drawPath(path, paint);
    canvas.restore();
  }

  void _drawSparkle(Canvas canvas, Offset center, double size, Paint paint, double angle) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    if (angle != 0) {
      canvas.rotate(angle);
    }
    final path = Path();
    path.moveTo(0, -size);
    path.quadraticBezierTo(0, 0, size, 0);
    path.quadraticBezierTo(0, 0, 0, size);
    path.quadraticBezierTo(0, 0, -size, 0);
    path.quadraticBezierTo(0, 0, 0, -size);
    canvas.drawPath(path, paint);
    canvas.restore();
  }

  void _drawParticles(Canvas canvas) {
    final paint = Paint()..style = PaintingStyle.fill;
    for (final p in particles) {
      final ratio = (p.life / p.maxLife).clamp(0.0, 1.0);
      final alpha = (ratio * 255).toInt();
      paint.color = p.color.withAlpha(alpha);
      final currentSize = p.size * (0.4 + 0.6 * ratio);

      if (p.shapeType == 1) {
        _drawHeart(canvas, p.position, currentSize, paint, p.rotation);
      } else if (p.shapeType == 2) {
        canvas.drawCircle(p.position, currentSize * 0.7, paint);
      } else {
        _drawSparkle(canvas, p.position, currentSize, paint, p.rotation);
      }
    }
  }

  @override
  bool shouldRepaint(covariant DrawingCanvasPainter oldDelegate) {
    return true;
  }
}
