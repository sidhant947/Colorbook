import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/drawing_stroke.dart';
import '../providers/saved_drawings_provider.dart';
import '../widgets/bouncy_button.dart';
import '../widgets/color_panel.dart';
import '../widgets/drawing_canvas.dart';
import '../widgets/kid_confirm_dialog.dart';
import '../widgets/tool_panel.dart';

class DrawingScreen extends ConsumerStatefulWidget {
  final String imagePath;
  final int imageIndex;

  const DrawingScreen({
    super.key,
    required this.imagePath,
    required this.imageIndex,
  });

  @override
  ConsumerState<DrawingScreen> createState() => _DrawingScreenState();
}

class _DrawingScreenState extends ConsumerState<DrawingScreen> with SingleTickerProviderStateMixin {
  final GlobalKey _canvasKey = GlobalKey();
  final List<DrawingStroke> _strokes = [];
  final List<MagicParticle> _particles = [];
  DrawingStroke? _currentStroke;
  late final Ticker _ticker;
  final math.Random _random = math.Random();

  ToolType _currentTool = ToolType.brush;
  Color _currentColor = const Color(0xFFEF233C);
  bool _isRainbow = true;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_onTick);
  }

  @override
  void dispose() {
    if (_ticker.isActive) {
      _ticker.stop();
    }
    _ticker.dispose();
    super.dispose();
  }

  void _startTickerIfNeeded() {
    if (!_ticker.isActive && _particles.isNotEmpty) {
      _ticker.start();
    }
  }

  void _onTick(Duration elapsed) {
    if (_particles.isEmpty) {
      if (_ticker.isActive) {
        _ticker.stop();
      }
      return;
    }
    setState(() {
      for (var i = _particles.length - 1; i >= 0; i--) {
        final p = _particles[i];
        p.position += p.velocity;
        p.velocity += const Offset(0, 0.15);
        p.rotation += 0.08;
        p.life -= 1;
        if (p.life <= 0) {
          _particles.removeAt(i);
        }
      }
      if (_particles.isEmpty && _ticker.isActive) {
        _ticker.stop();
      }
    });
  }

  void _emitTouchParticles(Offset pos) {
    if (_currentTool == ToolType.eraser) return;
    final count = _currentTool == ToolType.glitter ? 4 : 2;
    for (var i = 0; i < count; i++) {
      final angle = _random.nextDouble() * 2 * math.pi;
      final speed = 1.0 + _random.nextDouble() * 3.5;
      final vx = math.cos(angle) * speed;
      final vy = math.sin(angle) * speed - 1.2;

      final color = _isRainbow
          ? HSVColor.fromAHSV(1.0, _random.nextDouble() * 360, 0.9, 1.0).toColor()
          : _currentTool == ToolType.glitter
              ? Colors.amberAccent
              : _currentColor;

      final shape = _currentTool == ToolType.hearts
          ? 1
          : _currentTool == ToolType.glitter
              ? 0
              : _random.nextInt(3);

      _particles.add(
        MagicParticle(
          position: pos + Offset((_random.nextDouble() - 0.5) * 8, (_random.nextDouble() - 0.5) * 8),
          velocity: Offset(vx, vy),
          color: color,
          size: 10.0 + _random.nextDouble() * 12.0,
          life: 18.0 + _random.nextDouble() * 12.0,
          maxLife: 30.0,
          rotation: _random.nextDouble() * math.pi,
          shapeType: shape,
        ),
      );
    }
    _startTickerIfNeeded();
  }

  void _celebrate() {
    final size = MediaQuery.of(context).size;
    final centerX = size.width / 2;
    final centerY = size.height / 2;

    setState(() {
      for (var i = 0; i < 60; i++) {
        final angle = _random.nextDouble() * 2 * math.pi;
        final speed = 3.0 + _random.nextDouble() * 8.0;
        final vx = math.cos(angle) * speed;
        final vy = math.sin(angle) * speed - 3.0;
        final color = HSVColor.fromAHSV(1.0, _random.nextDouble() * 360, 0.95, 1.0).toColor();

        _particles.add(
          MagicParticle(
            position: Offset(centerX + (_random.nextDouble() - 0.5) * 60, centerY + (_random.nextDouble() - 0.5) * 60),
            velocity: Offset(vx, vy),
            color: color,
            size: 12.0 + _random.nextDouble() * 16.0,
            life: 40.0 + _random.nextDouble() * 25.0,
            maxLife: 65.0,
            rotation: _random.nextDouble() * math.pi,
            shapeType: _random.nextInt(3),
          ),
        );
      }
      _startTickerIfNeeded();
    });
  }

  double get _strokeWidth {
    switch (_currentTool) {
      case ToolType.pencil:
        return 4.5;
      case ToolType.glitter:
        return 10.0;
      case ToolType.marker:
        return 24.0;
      case ToolType.hearts:
        return 16.0;
      case ToolType.brush:
        return 16.0;
      case ToolType.eraser:
        return 32.0;
    }
  }

  void _onPanStart(DragStartDetails details) {
    final localPosition = details.localPosition;
    _emitTouchParticles(localPosition);

    setState(() {
      _currentStroke = DrawingStroke(
        points: [localPosition],
        color: _currentColor,
        strokeWidth: _strokeWidth,
        toolType: _currentTool,
        isRainbow: _isRainbow,
      );
    });
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (_currentStroke == null) return;
    final localPosition = details.localPosition;
    _emitTouchParticles(localPosition);

    setState(() {
      _currentStroke = _currentStroke!.copyWith(
        points: List<Offset>.from(_currentStroke!.points)..add(localPosition),
      );
    });
  }

  void _onPanEnd(DragEndDetails details) {
    if (_currentStroke == null) return;
    setState(() {
      _strokes.add(_currentStroke!);
      _currentStroke = null;
    });
  }

  void _undo() {
    if (_strokes.isNotEmpty) {
      setState(() {
        _strokes.removeLast();
      });
    }
  }

  Future<void> _clear() async {
    if (_strokes.isEmpty) return;
    final confirmed = await showKidConfirmDialog(
      context,
      icon: Icons.delete_rounded,
      iconColor: const Color(0xFF7B2CBF),
    );
    if (confirmed && mounted) {
      setState(() {
        _strokes.clear();
        _currentStroke = null;
      });
    }
  }

  Future<void> _handleBack() async {
    if (_strokes.isEmpty) {
      Navigator.of(context).pop();
      return;
    }
    final confirmed = await showKidConfirmDialog(
      context,
      icon: Icons.exit_to_app_rounded,
      iconColor: const Color(0xFFFFB703),
    );
    if (confirmed && mounted) {
      Navigator.of(context).pop();
    }
  }

  Future<void> _saveDrawing() async {
    _celebrate();
    try {
      final boundary = _canvasKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (boundary != null) {
        final image = await boundary.toImage(pixelRatio: 2.0);
        final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
        if (byteData != null) {
          final bytes = byteData.buffer.asUint8List();
          await ref.read(savedDrawingsProvider.notifier).saveDrawing(bytes);
        }
      }
    } catch (_) {}

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF28A745),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle_rounded, color: Colors.white, size: 28),
            SizedBox(width: 10),
            Text(
              'Drawing Saved! 🎨',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _strokes.isEmpty,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          _handleBack();
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFFFF8E7),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                Row(
                  children: [
                    _buildBackButton(),
                    const SizedBox(width: 10),
                    _buildCelebrationButton(),
                    const Spacer(),
                    _buildUndoButton(),
                    const SizedBox(width: 10),
                    _buildTrashButton(),
                    const SizedBox(width: 10),
                    _buildSaveButton(),
                  ],
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final isLandscape = constraints.maxWidth >= constraints.maxHeight;
                      final canvasWidget = Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: const Color(0xFFFFE5B4),
                            width: 3.5,
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x18000000),
                              blurRadius: 12,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Stack(
                            children: [
                              Positioned.fill(
                                child: RepaintBoundary(
                                  key: _canvasKey,
                                  child: Stack(
                                    children: [
                                      Positioned.fill(
                                        child: Container(color: Colors.white),
                                      ),
                                      Positioned.fill(
                                        child: CustomPaint(
                                          painter: DrawingCanvasPainter(
                                            strokes: _strokes,
                                            currentStroke: _currentStroke,
                                            particles: _particles,
                                          ),
                                          size: Size.infinite,
                                        ),
                                      ),
                                      Positioned.fill(
                                        child: IgnorePointer(
                                          child: Center(
                                            child: Padding(
                                              padding: const EdgeInsets.all(16.0),
                                              child: Image.asset(
                                                widget.imagePath,
                                                fit: BoxFit.contain,
                                                filterQuality: FilterQuality.high,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Positioned.fill(
                                child: GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onPanStart: _onPanStart,
                                  onPanUpdate: _onPanUpdate,
                                  onPanEnd: _onPanEnd,
                                  child: const SizedBox.expand(),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );

                      final toolPanel = ToolPanel(
                        direction: isLandscape ? Axis.vertical : Axis.horizontal,
                        currentTool: _currentTool,
                        onToolSelected: (tool) {
                          setState(() {
                            _currentTool = tool;
                          });
                        },
                      );

                      final colorPanel = ColorPanel(
                        direction: isLandscape ? Axis.vertical : Axis.horizontal,
                        currentColor: _currentColor,
                        isRainbow: _isRainbow,
                        onColorSelected: (color) {
                          setState(() {
                            _currentColor = color;
                            _isRainbow = false;
                          });
                        },
                        onRainbowSelected: () {
                          setState(() {
                            _isRainbow = true;
                          });
                        },
                      );

                      if (isLandscape) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            toolPanel,
                            const SizedBox(width: 10),
                            Expanded(child: canvasWidget),
                            const SizedBox(width: 10),
                            colorPanel,
                          ],
                        );
                      }

                      return Column(
                        children: [
                          Expanded(child: canvasWidget),
                          const SizedBox(height: 8),
                          toolPanel,
                          const SizedBox(height: 8),
                          colorPanel,
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackButton() {
    return BouncyButton(
      key: const Key('back_button'),
      width: 56,
      height: 56,
      onTap: _handleBack,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFFEE55), Color(0xFFFFB703)],
        ),
        border: Border.all(color: Colors.white, width: 3.5),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: const Icon(
        Icons.arrow_back_rounded,
        color: Colors.white,
        size: 36,
      ),
    );
  }

  Widget _buildSaveButton() {
    return BouncyButton(
      key: const Key('save_button'),
      width: 56,
      height: 56,
      onTap: _saveDrawing,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF55E67A), Color(0xFF28A745)],
        ),
        border: Border.all(color: Colors.white, width: 3.5),
        boxShadow: const [
          BoxShadow(
            color: Color(0x3328A745),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: const Icon(
        Icons.save_rounded,
        color: Colors.white,
        size: 34,
      ),
    );
  }

  Widget _buildUndoButton() {
    final canUndo = _strokes.isNotEmpty;
    return BouncyButton(
      key: const Key('undo_button'),
      width: 56,
      height: 56,
      onTap: canUndo ? _undo : null,
      decoration: BoxDecoration(
        color: const Color(0xFFFFF9EE),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFFFE0B2),
          width: 3.2,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x22000000),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 150),
        opacity: canUndo ? 1.0 : 0.5,
        child: const Icon(
          Icons.undo_rounded,
          color: Color(0xFFE09F3E),
          size: 34,
        ),
      ),
    );
  }

  Widget _buildTrashButton() {
    return BouncyButton(
      key: const Key('trash_button'),
      width: 56,
      height: 56,
      onTap: _clear,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFB366FF), Color(0xFF7B2CBF)],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white, width: 3.2),
        boxShadow: const [
          BoxShadow(
            color: Color(0x337B2CBF),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: const Icon(
        Icons.delete_rounded,
        color: Colors.white,
        size: 34,
      ),
    );
  }

  Widget _buildCelebrationButton() {
    return BouncyButton(
      key: const Key('celebration_button'),
      width: 56,
      height: 56,
      onTap: _celebrate,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFF9E00), Color(0xFFFF5400)],
        ),
        border: Border.all(color: Colors.white, width: 3.5),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33FF5400),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: const Icon(
        Icons.star_rounded,
        color: Colors.white,
        size: 34,
      ),
    );
  }
}
