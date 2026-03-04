import 'package:paintone/features/editor/domain/editor_state.dart';
import 'package:paintone/features/editor/domain/overlay_stroke.dart';

/// Base class for all undoable editor commands.
///
/// Every canvas mutation MUST go through a command subclass —
/// NEVER mutate EditorState directly. (SPEC.md §7.1)
abstract class EditorCommand {
  void execute(EditorState state);
  void undo(EditorState state);
  Map<String, dynamic> toJson();

  factory EditorCommand.fromJson(Map<String, dynamic> json) {
    switch (json['type'] as String) {
      case 'fill_path':
        return FillPathCommand(
          pathId: json['pathId'] as String,
          previousColor: json['previousColor'] as int?,
          newColor: json['newColor'] as int,
        );
      case 'erase_path':
        return ErasePathCommand(
          pathId: json['pathId'] as String,
          previousColor: json['previousColor'] as int,
        );
      case 'add_stroke':
        return AddStrokeCommand(
          stroke: OverlayStroke.fromJson(json['stroke'] as Map<String, dynamic>),
        );
      case 'erase_stroke':
        return EraseStrokeCommand(
          strokeIndex: json['strokeIndex'] as int,
          stroke: OverlayStroke.fromJson(json['stroke'] as Map<String, dynamic>),
        );
      default:
        throw ArgumentError('Unknown command type: ${json['type']}');
    }
  }
}

/// Bucket fill — colors an entire path with the active color.
class FillPathCommand implements EditorCommand {
  final String pathId;
  final int? previousColor;
  final int newColor;

  FillPathCommand({
    required this.pathId,
    required this.previousColor,
    required this.newColor,
  });

  @override
  void execute(EditorState state) => state.pathColors[pathId] = newColor;

  @override
  void undo(EditorState state) {
    if (previousColor != null) {
      state.pathColors[pathId] = previousColor!;
    } else {
      state.pathColors.remove(pathId);
    }
  }

  @override
  Map<String, dynamic> toJson() => {
        'type': 'fill_path',
        'pathId': pathId,
        'previousColor': previousColor,
        'newColor': newColor,
      };
}

/// Erase path fill — removes the bucket fill from a path.
class ErasePathCommand implements EditorCommand {
  final String pathId;
  final int previousColor;

  ErasePathCommand({
    required this.pathId,
    required this.previousColor,
  });

  @override
  void execute(EditorState state) => state.pathColors.remove(pathId);

  @override
  void undo(EditorState state) => state.pathColors[pathId] = previousColor;

  @override
  Map<String, dynamic> toJson() => {
        'type': 'erase_path',
        'pathId': pathId,
        'previousColor': previousColor,
      };
}

/// Add overlay stroke — records a brush or crayon stroke.
class AddStrokeCommand implements EditorCommand {
  final OverlayStroke stroke;

  AddStrokeCommand({required this.stroke});

  @override
  void execute(EditorState state) => state.overlayStrokes.add(stroke);

  @override
  void undo(EditorState state) => state.overlayStrokes.removeLast();

  @override
  Map<String, dynamic> toJson() => {
        'type': 'add_stroke',
        'stroke': stroke.toJson(),
      };
}

/// Erase overlay stroke — removes a specific overlay stroke by index.
class EraseStrokeCommand implements EditorCommand {
  final int strokeIndex;
  final OverlayStroke stroke;

  EraseStrokeCommand({
    required this.strokeIndex,
    required this.stroke,
  });

  @override
  void execute(EditorState state) =>
      state.overlayStrokes.removeAt(strokeIndex);

  @override
  void undo(EditorState state) =>
      state.overlayStrokes.insert(strokeIndex, stroke);

  @override
  Map<String, dynamic> toJson() => {
        'type': 'erase_stroke',
        'strokeIndex': strokeIndex,
        'stroke': stroke.toJson(),
      };
}
