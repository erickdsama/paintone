import 'package:paintone/features/editor/domain/overlay_stroke.dart';

/// Mutable state for the editor canvas.
///
/// Holds the current path fill colors, overlay strokes, and
/// completion percentage. Mutated exclusively through EditorCommand
/// subclasses via the EditorStateNotifier.
class EditorState {
  /// PathID → ARGB color int for bucket fills.
  final Map<String, int> pathColors;

  /// Overlay strokes drawn by brush/crayon tools.
  final List<OverlayStroke> overlayStrokes;

  /// Total number of fillable paths in the current SVG.
  final int totalPaths;

  /// 0.0 – 1.0 completion percentage (filled paths / total paths).
  double get completionPercentage {
    if (totalPaths == 0) return 0.0;
    return pathColors.length / totalPaths;
  }

  EditorState({
    Map<String, int>? pathColors,
    List<OverlayStroke>? overlayStrokes,
    this.totalPaths = 0,
  })  : pathColors = pathColors ?? {},
        overlayStrokes = overlayStrokes ?? [];

  EditorState copyWith({
    Map<String, int>? pathColors,
    List<OverlayStroke>? overlayStrokes,
    int? totalPaths,
  }) {
    return EditorState(
      pathColors: pathColors ?? Map.from(this.pathColors),
      overlayStrokes: overlayStrokes ?? List.from(this.overlayStrokes),
      totalPaths: totalPaths ?? this.totalPaths,
    );
  }
}
