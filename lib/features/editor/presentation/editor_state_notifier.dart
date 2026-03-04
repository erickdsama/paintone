import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:paintone/core/constants/app_constants.dart';
import 'package:paintone/features/editor/domain/editor_command.dart';
import 'package:paintone/features/editor/domain/editor_state.dart';
import 'package:paintone/features/editor/domain/overlay_stroke.dart';

/// Manages editor state with undo/redo via the command pattern.
///
/// SPEC.md §7.2 — All canvas mutations go through executeCommand().
/// History is persisted to Isar on a 2-second debounce.
class EditorStateNotifier extends StateNotifier<EditorState> {
  final String catalogItemId;
  final List<EditorCommand> _history = [];
  int _historyIndex = -1;
  Timer? _saveDebounce;

  EditorStateNotifier(this.catalogItemId, {EditorState? initialState})
      : super(initialState ?? EditorState());

  /// Whether undo is available.
  bool get canUndo => _historyIndex >= 0;

  /// Whether redo is available.
  bool get canRedo => _historyIndex < _history.length - 1;

  /// How complete the drawing is (0.0–1.0).
  double get completionPercentage => state.completionPercentage;

  /// Execute a command and push it onto the history stack.
  ///
  /// Trims any redo history beyond the current index.
  void executeCommand(EditorCommand cmd) {
    if (_historyIndex < _history.length - 1) {
      _history.removeRange(_historyIndex + 1, _history.length);
    }
    cmd.execute(state);
    _history.add(cmd);
    _historyIndex++;
    _notifyChanged();
  }

  /// Undo the last command.
  void undo() {
    if (!canUndo) return;
    _history[_historyIndex].undo(state);
    _historyIndex--;
    _notifyChanged();
    HapticFeedback.mediumImpact();
  }

  /// Redo the last undone command.
  void redo() {
    if (!canRedo) return;
    _historyIndex++;
    _history[_historyIndex].execute(state);
    _notifyChanged();
    HapticFeedback.mediumImpact();
  }

  /// Initialize state from persisted JSON data.
  void restoreFromJson({
    required String pathColorsJson,
    required String overlayStrokesJson,
    required String commandHistoryJson,
    required int commandIndex,
    required int totalPaths,
  }) {
    // Restore path colors
    final Map<String, dynamic> colorsMap =
        pathColorsJson.isNotEmpty ? jsonDecode(pathColorsJson) : {};
    final pathColors = colorsMap.map(
      (key, value) => MapEntry(key, value as int),
    );

    // Restore overlay strokes
    final List<dynamic> strokesList =
        overlayStrokesJson.isNotEmpty ? jsonDecode(overlayStrokesJson) : [];
    final overlayStrokes = strokesList
        .map((s) => OverlayStroke.fromJson(s as Map<String, dynamic>))
        .toList();

    // Restore command history
    final List<dynamic> cmdList =
        commandHistoryJson.isNotEmpty ? jsonDecode(commandHistoryJson) : [];
    _history.clear();
    _history.addAll(
      cmdList
          .map((c) => EditorCommand.fromJson(c as Map<String, dynamic>))
          .toList(),
    );
    _historyIndex = commandIndex;

    state = EditorState(
      pathColors: pathColors,
      overlayStrokes: overlayStrokes,
      totalPaths: totalPaths,
    );
  }

  /// Serialize the current state for Isar persistence.
  Map<String, dynamic> toSerializedState() {
    return {
      'pathColorsJson': jsonEncode(state.pathColors),
      'overlayStrokesJson':
          jsonEncode(state.overlayStrokes.map((s) => s.toJson()).toList()),
      'commandHistoryJson':
          jsonEncode(_history.map((c) => c.toJson()).toList()),
      'commandIndex': _historyIndex,
      'completionPercentage': state.completionPercentage,
    };
  }

  void _notifyChanged() {
    state = state.copyWith();
    _debounceSave();
  }

  void _debounceSave() {
    _saveDebounce?.cancel();
    _saveDebounce = Timer(
      const Duration(milliseconds: AppConstants.saveDebounceMs),
      _saveToIsar,
    );
  }

  Future<void> _saveToIsar() async {
    // TODO: Implement actual Isar save when DB is initialized
    // final data = toSerializedState();
    // await isarService.saveDrawingProgress(catalogItemId, data);
  }

  @override
  void dispose() {
    _saveDebounce?.cancel();
    super.dispose();
  }
}
