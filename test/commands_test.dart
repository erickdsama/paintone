import 'package:flutter_test/flutter_test.dart';
import 'package:paintone/features/editor/domain/editor_command.dart';
import 'package:paintone/features/editor/domain/editor_state.dart';
import 'package:paintone/features/editor/domain/overlay_stroke.dart';
import 'package:paintone/features/editor/domain/tool_mode.dart';
import 'dart:ui';

void main() {
  group('FillPathCommand', () {
    test('execute fills path with new color', () {
      final state = EditorState(totalPaths: 3);
      final cmd = FillPathCommand(
        pathId: 'p1',
        previousColor: null,
        newColor: 0xFFFF0000,
      );
      cmd.execute(state);
      expect(state.pathColors['p1'], 0xFFFF0000);
    });

    test('undo removes fill when no previous color', () {
      final state = EditorState(
        pathColors: {'p1': 0xFFFF0000},
        totalPaths: 3,
      );
      final cmd = FillPathCommand(
        pathId: 'p1',
        previousColor: null,
        newColor: 0xFFFF0000,
      );
      cmd.undo(state);
      expect(state.pathColors.containsKey('p1'), false);
    });

    test('undo restores previous color', () {
      final state = EditorState(
        pathColors: {'p1': 0xFF00FF00},
        totalPaths: 3,
      );
      final cmd = FillPathCommand(
        pathId: 'p1',
        previousColor: 0xFFFF0000,
        newColor: 0xFF00FF00,
      );
      cmd.undo(state);
      expect(state.pathColors['p1'], 0xFFFF0000);
    });

    test('serializes and deserializes', () {
      final cmd = FillPathCommand(
        pathId: 'p1',
        previousColor: 0xFFFF0000,
        newColor: 0xFF00FF00,
      );
      final json = cmd.toJson();
      final restored = EditorCommand.fromJson(json) as FillPathCommand;
      expect(restored.pathId, 'p1');
      expect(restored.previousColor, 0xFFFF0000);
      expect(restored.newColor, 0xFF00FF00);
    });
  });

  group('ErasePathCommand', () {
    test('execute removes fill', () {
      final state = EditorState(
        pathColors: {'p1': 0xFFFF0000},
        totalPaths: 3,
      );
      final cmd = ErasePathCommand(pathId: 'p1', previousColor: 0xFFFF0000);
      cmd.execute(state);
      expect(state.pathColors.containsKey('p1'), false);
    });

    test('undo restores fill', () {
      final state = EditorState(totalPaths: 3);
      final cmd = ErasePathCommand(pathId: 'p1', previousColor: 0xFFFF0000);
      cmd.undo(state);
      expect(state.pathColors['p1'], 0xFFFF0000);
    });
  });

  group('AddStrokeCommand', () {
    test('execute adds stroke', () {
      final state = EditorState(totalPaths: 3);
      final stroke = OverlayStroke(
        points: [const Offset(10, 10), const Offset(20, 20)],
        color: 0xFFFF0000,
        tool: ToolMode.brush,
        width: 12.0,
      );
      final cmd = AddStrokeCommand(stroke: stroke);
      cmd.execute(state);
      expect(state.overlayStrokes.length, 1);
    });

    test('undo removes last stroke', () {
      final stroke = OverlayStroke(
        points: [const Offset(10, 10)],
        color: 0xFFFF0000,
        tool: ToolMode.brush,
        width: 12.0,
      );
      final state = EditorState(
        overlayStrokes: [stroke],
        totalPaths: 3,
      );
      final cmd = AddStrokeCommand(stroke: stroke);
      cmd.undo(state);
      expect(state.overlayStrokes, isEmpty);
    });
  });

  group('EraseStrokeCommand', () {
    test('execute removes stroke at index', () {
      final stroke = OverlayStroke(
        points: [const Offset(10, 10)],
        color: 0xFFFF0000,
        tool: ToolMode.brush,
        width: 12.0,
      );
      final state = EditorState(
        overlayStrokes: [stroke],
        totalPaths: 3,
      );
      final cmd = EraseStrokeCommand(strokeIndex: 0, stroke: stroke);
      cmd.execute(state);
      expect(state.overlayStrokes, isEmpty);
    });

    test('undo re-inserts stroke at index', () {
      final stroke = OverlayStroke(
        points: [const Offset(10, 10)],
        color: 0xFFFF0000,
        tool: ToolMode.brush,
        width: 12.0,
      );
      final state = EditorState(totalPaths: 3);
      final cmd = EraseStrokeCommand(strokeIndex: 0, stroke: stroke);
      cmd.undo(state);
      expect(state.overlayStrokes.length, 1);
      expect(state.overlayStrokes[0].color, 0xFFFF0000);
    });
  });

  group('EditorState', () {
    test('completionPercentage is 0 when no paths filled', () {
      final state = EditorState(totalPaths: 5);
      expect(state.completionPercentage, 0.0);
    });

    test('completionPercentage is correct for partial fill', () {
      final state = EditorState(
        pathColors: {'p1': 0xFFFF0000, 'p2': 0xFF00FF00},
        totalPaths: 4,
      );
      expect(state.completionPercentage, 0.5);
    });

    test('completionPercentage is 1.0 when all paths filled', () {
      final state = EditorState(
        pathColors: {'p1': 0xFFFF0000, 'p2': 0xFF00FF00, 'p3': 0xFF0000FF},
        totalPaths: 3,
      );
      expect(state.completionPercentage, 1.0);
    });

    test('completionPercentage is 0 when no total paths', () {
      final state = EditorState(totalPaths: 0);
      expect(state.completionPercentage, 0.0);
    });
  });

  group('OverlayStroke', () {
    test('addPoint creates new stroke with extra point', () {
      final stroke = OverlayStroke(
        points: [const Offset(10, 10)],
        color: 0xFFFF0000,
        tool: ToolMode.brush,
        width: 12.0,
      );
      final updated = stroke.addPoint(const Offset(20, 20));
      expect(updated.points.length, 2);
      expect(stroke.points.length, 1); // Original unchanged
    });

    test('serializes and deserializes', () {
      final stroke = OverlayStroke(
        points: [const Offset(10, 20), const Offset(30, 40)],
        color: 0xFFFF0000,
        tool: ToolMode.crayon,
        width: 8.0,
      );
      final json = stroke.toJson();
      final restored = OverlayStroke.fromJson(json);
      expect(restored.points.length, 2);
      expect(restored.points[0].dx, 10);
      expect(restored.color, 0xFFFF0000);
      expect(restored.tool, ToolMode.crayon);
      expect(restored.width, 8.0);
    });
  });
}
