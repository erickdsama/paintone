import 'package:isar/isar.dart';

part 'drawing_progress.g.dart';

/// Local Isar storage for drawing progress — SPEC.md §4.2.
///
/// Stores path colors, overlay strokes, and command history
/// for offline persistence and cross-session undo/redo.
@collection
class DrawingProgress {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String catalogItemId;

  /// Serialized Map<String, int> — PathID → ARGB HexColor.
  late String pathColorsJson;

  /// Serialized list of overlay brush/crayon strokes.
  late String overlayStrokesJson;

  /// Serialized List<EditorCommand> for undo/redo.
  late String commandHistoryJson;

  /// Current position in command history.
  late int commandIndex;

  /// 0.0 – 1.0 completion percentage.
  late double completionPercentage;

  late DateTime lastModifiedLocal;
}
