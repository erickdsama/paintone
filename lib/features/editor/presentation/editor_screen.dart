import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:paintone/core/constants/app_constants.dart';
import 'package:paintone/core/providers.dart';
import 'package:paintone/core/theme/app_colors.dart';
import 'package:paintone/core/utils/svg_parser_service.dart';
import 'package:paintone/features/editor/domain/editor_command.dart';
import 'package:paintone/features/editor/domain/editor_state.dart';
import 'package:paintone/features/editor/domain/overlay_stroke.dart';
import 'package:paintone/features/editor/domain/tool_mode.dart';
import 'package:paintone/features/editor/domain/vector_element.dart';
import 'package:paintone/features/editor/presentation/canvas_painter.dart';

/// Editor / Canvas screen — SPEC.md §6.5 (THE CORE).
///
/// Downloads the SVG from Firestore, parses it, and renders the interactive
/// coloring canvas with tools, palette, and undo/redo.
class EditorScreen extends ConsumerStatefulWidget {
  final String catalogItemId;
  const EditorScreen({super.key, required this.catalogItemId});

  @override
  ConsumerState<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends ConsumerState<EditorScreen> {
  late ConfettiController _confettiController;
  ParsedSvg? _parsedSvg;
  OverlayStroke? _activeStroke;
  bool _celebrated = false;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(
      duration: Duration(milliseconds: AppConstants.celebrationDurationMs),
    );
    _loadSvgFromFirestore();
  }

  Future<void> _loadSvgFromFirestore() async {
    try {
      final repo = ref.read(catalogRepositoryProvider);
      // Fetch the catalog item to get its SVG URL
      final item = await repo.getItem(widget.catalogItemId);
      if (item == null) {
        setState(() {
          _error = 'Dibujo no encontrado';
          _loading = false;
        });
        return;
      }

      // Download the SVG from Storage
      final svgString = await repo.downloadSvg(item.svgUrl);

      // Parse the SVG
      final parser = SvgParserService();
      final parsedSvg = parser.parse(svgString);

      setState(() {
        _parsedSvg = parsedSvg;
        _loading = false;
      });

      // Initialize editor state with total paths
      final notifier = ref.read(editorProvider(widget.catalogItemId).notifier);
      notifier.restoreFromJson(
        pathColorsJson: '',
        overlayStrokesJson: '',
        commandHistoryJson: '',
        commandIndex: -1,
        totalPaths: parsedSvg.elements.length,
      );
    } catch (e) {
      setState(() {
        _error = 'Error al cargar: $e';
        _loading = false;
      });
    }
  }

  void _onTap(Offset localPos, EditorState state) {
    final tool = ref.read(activeToolProvider);
    final color = ref.read(activeColorProvider);
    final notifier = ref.read(editorProvider(widget.catalogItemId).notifier);

    if (_parsedSvg == null) return;

    final hitId = detectHit(localPos, _parsedSvg!.elements);

    switch (tool) {
      case ToolMode.bucket:
        if (hitId != null) {
          notifier.executeCommand(FillPathCommand(
            pathId: hitId,
            previousColor: state.pathColors[hitId],
            newColor: color.value,
          ));
          HapticFeedback.lightImpact();
          ref.read(audioServiceProvider).play('audio/fill_pop.mp3');
          _checkCelebration();
        }
        break;

      case ToolMode.eraser:
        if (hitId != null && state.pathColors.containsKey(hitId)) {
          notifier.executeCommand(ErasePathCommand(
            pathId: hitId,
            previousColor: state.pathColors[hitId]!,
          ));
          HapticFeedback.lightImpact();
        } else {
          for (int i = state.overlayStrokes.length - 1; i >= 0; i--) {
            if (strokeContainsPoint(state.overlayStrokes[i], localPos)) {
              notifier.executeCommand(EraseStrokeCommand(
                strokeIndex: i,
                stroke: state.overlayStrokes[i],
              ));
              HapticFeedback.lightImpact();
              break;
            }
          }
        }
        break;

      default:
        break;
    }
  }

  void _onPanStart(Offset localPos) {
    final tool = ref.read(activeToolProvider);
    if (tool != ToolMode.brush && tool != ToolMode.crayon) return;

    final color = ref.read(activeColorProvider);
    final strokeWidth = ref.read(strokeWidthProvider);

    setState(() {
      _activeStroke = OverlayStroke(
        points: [localPos],
        color: color.value,
        tool: tool,
        width: strokeWidth,
      );
    });
  }

  void _onPanUpdate(Offset localPos) {
    if (_activeStroke == null) return;
    setState(() {
      _activeStroke = _activeStroke!.addPoint(localPos);
    });
  }

  void _onPanEnd() {
    if (_activeStroke == null) return;
    final notifier = ref.read(editorProvider(widget.catalogItemId).notifier);
    notifier.executeCommand(AddStrokeCommand(stroke: _activeStroke!));
    setState(() => _activeStroke = null);
  }

  void _checkCelebration() {
    if (_celebrated) return;
    final state = ref.read(editorProvider(widget.catalogItemId));
    if (state.completionPercentage >= 1.0) {
      _celebrated = true;
      _confettiController.play();
      HapticFeedback.heavyImpact();
      ref.read(audioServiceProvider).play('audio/celebration.mp3');
    }
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(editorProvider(widget.catalogItemId));
    final activeTool = ref.watch(activeToolProvider);
    final activeColor = ref.watch(activeColorProvider);
    final strokeWidth = ref.watch(strokeWidthProvider);
    final notifier = ref.read(editorProvider(widget.catalogItemId).notifier);

    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return Scaffold(
      backgroundColor: AppColors.canvasBase,
      body: SafeArea(
        child: Stack(
          children: [
            // Main layout
            if (_loading)
              const Center(
                child: CircularProgressIndicator(color: AppColors.brandPrimary),
              )
            else if (_error != null)
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error_outline, size: 48, color: AppColors.textLight),
                    const SizedBox(height: 12),
                    Text(_error!, style: const TextStyle(color: AppColors.textDark)),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () => context.go('/home'),
                      child: const Text('Volver'),
                    ),
                  ],
                ),
              )
            else if (isLandscape)
              _buildLandscapeLayout(state, activeTool, activeColor, strokeWidth, notifier)
            else
              _buildPortraitLayout(state, activeTool, activeColor, strokeWidth, notifier),

            // HUD (top-left: back, undo, redo)
            Positioned(
              top: 8,
              left: 8,
              child: Row(
                children: [
                  _HudButton(
                    icon: Icons.arrow_back_rounded,
                    onTap: () => context.go('/home'),
                  ),
                  const SizedBox(width: 8),
                  _HudButton(
                    icon: Icons.undo_rounded,
                    onTap: notifier.canUndo ? notifier.undo : null,
                    disabled: !notifier.canUndo,
                  ),
                  const SizedBox(width: 8),
                  _HudButton(
                    icon: Icons.redo_rounded,
                    onTap: notifier.canRedo ? notifier.redo : null,
                    disabled: !notifier.canRedo,
                  ),
                ],
              ),
            ),

            // Completion percentage
            if (_parsedSvg != null)
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.85),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    '${(state.completionPercentage * 100).toInt()}%',
                    style: const TextStyle(
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: AppColors.brandPrimary,
                    ),
                  ),
                ),
              ),

            // Confetti overlay
            Align(
              alignment: Alignment.topCenter,
              child: ConfettiWidget(
                confettiController: _confettiController,
                blastDirectionality: BlastDirectionality.explosive,
                shouldLoop: false,
                colors: const [
                  AppColors.brandPrimary,
                  AppColors.brandSecondary,
                  Color(0xFFFFD700),
                  Color(0xFF00C853),
                  Color(0xFF2196F3),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPortraitLayout(
    EditorState state,
    ToolMode activeTool,
    Color activeColor,
    double strokeWidth,
    dynamic notifier,
  ) {
    return Column(
      children: [
        Expanded(flex: 3, child: _buildCanvas(state)),
        _ToolBelt(
          activeTool: activeTool,
          activeColor: activeColor,
          strokeWidth: strokeWidth,
          isLandscape: false,
          onToolChanged: (tool) {
            ref.read(activeToolProvider.notifier).state = tool;
            HapticFeedback.selectionClick();
          },
          onColorChanged: (color) {
            ref.read(activeColorProvider.notifier).state = color;
            HapticFeedback.selectionClick();
          },
          onStrokeWidthChanged: (w) {
            ref.read(strokeWidthProvider.notifier).state = w;
          },
        ),
      ],
    );
  }

  Widget _buildLandscapeLayout(
    EditorState state,
    ToolMode activeTool,
    Color activeColor,
    double strokeWidth,
    dynamic notifier,
  ) {
    return Row(
      children: [
        Expanded(flex: 4, child: _buildCanvas(state)),
        SizedBox(
          width: 100,
          child: _ToolBelt(
            activeTool: activeTool,
            activeColor: activeColor,
            strokeWidth: strokeWidth,
            isLandscape: true,
            onToolChanged: (tool) {
              ref.read(activeToolProvider.notifier).state = tool;
              HapticFeedback.selectionClick();
            },
            onColorChanged: (color) {
              ref.read(activeColorProvider.notifier).state = color;
              HapticFeedback.selectionClick();
            },
            onStrokeWidthChanged: (w) {
              ref.read(strokeWidthProvider.notifier).state = w;
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCanvas(EditorState state) {
    if (_parsedSvg == null) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.brandPrimary),
      );
    }

    return GestureDetector(
      onTapDown: (details) => _onTap(details.localPosition, state),
      onPanStart: (details) => _onPanStart(details.localPosition),
      onPanUpdate: (details) => _onPanUpdate(details.localPosition),
      onPanEnd: (_) => _onPanEnd(),
      child: RepaintBoundary(
        child: CustomPaint(
          painter: CanvasPainter(
            viewBoxWidth: _parsedSvg!.viewBoxWidth,
            viewBoxHeight: _parsedSvg!.viewBoxHeight,
            elements: _parsedSvg!.elements,
            pathColors: state.pathColors,
            overlayStrokes: state.overlayStrokes,
            activeStroke: _activeStroke,
          ),
          size: Size.infinite,
        ),
      ),
    );
  }
}

/// Glassmorphism HUD button (back, undo, redo).
class _HudButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final bool disabled;

  const _HudButton({
    required this.icon,
    this.onTap,
    this.disabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: disabled ? null : onTap,
      child: Container(
        width: AppConstants.minTouchTarget,
        height: AppConstants.minTouchTarget,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.85),
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x1A000000),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Icon(
          icon,
          size: AppConstants.undoRedoIconSize,
          color: disabled ? AppColors.textLight : AppColors.textDark,
        ),
      ),
    );
  }
}

/// Tool belt widget — supports both portrait (bottom) and landscape (right side).
class _ToolBelt extends StatelessWidget {
  final ToolMode activeTool;
  final Color activeColor;
  final double strokeWidth;
  final bool isLandscape;
  final ValueChanged<ToolMode> onToolChanged;
  final ValueChanged<Color> onColorChanged;
  final ValueChanged<double> onStrokeWidthChanged;

  const _ToolBelt({
    required this.activeTool,
    required this.activeColor,
    required this.strokeWidth,
    required this.isLandscape,
    required this.onToolChanged,
    required this.onColorChanged,
    required this.onStrokeWidthChanged,
  });

  @override
  Widget build(BuildContext context) {
    if (isLandscape) return _buildVerticalBelt();
    return _buildHorizontalBelt();
  }

  Widget _buildHorizontalBelt() {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppConstants.bottomSheetRadius),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 15,
            offset: Offset(0, -4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(AppConstants.screenPadding),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildToolRow(isVertical: false),
          if (activeTool == ToolMode.brush || activeTool == ToolMode.crayon)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: _buildSlider(),
            ),
          const SizedBox(height: 8),
          SizedBox(
            height: AppConstants.colorSwatchSize + 8,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: AppColors.kidPalette.length,
              itemBuilder: (_, i) => _colorSwatch(AppColors.kidPalette[i]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVerticalBelt() {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.horizontal(
          left: Radius.circular(AppConstants.bottomSheetRadius),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 15,
            offset: Offset(-4, 0),
          ),
        ],
      ),
      padding: const EdgeInsets.all(8),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildToolRow(isVertical: true),
            if (activeTool == ToolMode.brush || activeTool == ToolMode.crayon) ...[
              const SizedBox(height: 8),
              RotatedBox(
                quarterTurns: 3,
                child: SizedBox(width: 80, child: _buildSlider()),
              ),
            ],
            const SizedBox(height: 8),
            Wrap(
              spacing: 4,
              runSpacing: 4,
              children: AppColors.kidPalette.map((c) => _colorSwatch(c)).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToolRow({required bool isVertical}) {
    final tools = [
      (ToolMode.bucket, Icons.format_paint_rounded, 'Balde'),
      (ToolMode.brush, Icons.brush_rounded, 'Pincel'),
      (ToolMode.crayon, Icons.edit_rounded, 'Crayón'),
      (ToolMode.eraser, Icons.auto_fix_high_rounded, 'Borrar'),
    ];

    final children = tools.map((t) {
      final isActive = activeTool == t.$1;
      return GestureDetector(
        onTap: () => onToolChanged(t.$1),
        child: Container(
          width: AppConstants.minTouchTarget,
          height: AppConstants.minTouchTarget,
          decoration: BoxDecoration(
            color: isActive ? AppColors.brandPrimary : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(
            t.$2,
            color: isActive ? Colors.white : AppColors.textDark,
            size: AppConstants.toolIconSize,
          ),
        ),
      );
    }).toList();

    if (isVertical) {
      return Column(mainAxisSize: MainAxisSize.min, children: children);
    }
    return Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: children);
  }

  Widget _buildSlider() {
    return Slider(
      value: strokeWidth,
      min: AppConstants.minStrokeWidth,
      max: AppConstants.maxStrokeWidth,
      onChanged: onStrokeWidthChanged,
    );
  }

  Widget _colorSwatch(Color color) {
    final isSelected = activeColor.value == color.value;
    return GestureDetector(
      onTap: () => onColorChanged(color),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: AppConstants.colorSwatchSize,
        height: AppConstants.colorSwatchSize,
        margin: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: color == const Color(0xFFFFFFFF)
                ? AppColors.canvasBase
                : Colors.transparent,
            width: 2,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: color.withOpacity(0.4),
                    blurRadius: 8,
                    spreadRadius: 2,
                  ),
                ]
              : null,
        ),
        child: isSelected
            ? Icon(
                Icons.check_rounded,
                color: color.computeLuminance() > 0.5
                    ? AppColors.textDark
                    : Colors.white,
                size: 22,
              )
            : null,
      ),
    );
  }
}
