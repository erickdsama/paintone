import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import 'package:paintone/core/constants/app_constants.dart';
import 'package:paintone/features/editor/domain/overlay_stroke.dart';
import 'package:paintone/features/editor/domain/tool_mode.dart';
import 'package:paintone/features/editor/domain/vector_element.dart';

/// Custom painter for the vector canvas — SPEC.md §5.4.
///
/// Renders in strict 3-layer order:
///   Layer 1: Path fills (bucket tool results)
///   Layer 2: Overlay strokes (brush/crayon)
///   Layer 3: Original line-art outlines (ALWAYS LAST, ALWAYS ON TOP)
class CanvasPainter extends CustomPainter {
  final double viewBoxWidth;
  final double viewBoxHeight;
  final List<VectorElement> elements;
  final Map<String, int> pathColors;
  final List<OverlayStroke> overlayStrokes;
  final OverlayStroke? activeStroke;

  CanvasPainter({
    required this.viewBoxWidth,
    required this.viewBoxHeight,
    required this.elements,
    required this.pathColors,
    required this.overlayStrokes,
    this.activeStroke,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // ── Compute transform (uniform scale, centered) ──
    final scaleX = size.width / viewBoxWidth;
    final scaleY = size.height / viewBoxHeight;
    final scale = math.min(scaleX, scaleY);

    final dx = (size.width - (viewBoxWidth * scale)) / 2;
    final dy = (size.height - (viewBoxHeight * scale)) / 2;

    final matrix = Float64List(16);
    matrix[0] = scale;
    matrix[5] = scale;
    matrix[10] = 1;
    matrix[12] = dx;
    matrix[13] = dy;
    matrix[15] = 1;

    // Transform all paths
    final transformedPaths = <String, ui.Path>{};
    for (final element in elements) {
      final tp = element.originalPath.transform(matrix);
      element.transformedPath = tp;
      transformedPaths[element.id] = tp;
    }

    // ── LAYER 1: Path Fills (Bucket tool results) ──
    for (final element in elements) {
      final color = pathColors[element.id];
      if (color != null) {
        final paint = Paint()
          ..style = PaintingStyle.fill
          ..color = Color(color);
        canvas.drawPath(element.transformedPath!, paint);
      }
    }

    // ── LAYER 2: Brush & Crayon Overlay Strokes ──
    void drawStroke(OverlayStroke stroke) {
      if (stroke.points.isEmpty) return;

      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = stroke.width * scale
        ..color = Color(stroke.color);

      if (stroke.tool == ToolMode.brush) {
        paint.maskFilter = MaskFilter.blur(BlurStyle.normal, 3.0 * scale);
      }
      // Crayon texture would use an ImageShader — simplified for now
      // with a reduced opacity to simulate texture.
      if (stroke.tool == ToolMode.crayon) {
        paint.color = Color(stroke.color).withOpacity(0.7);
        paint.strokeWidth = stroke.width * scale * 1.5;
      }

      final path = ui.Path();
      path.moveTo(stroke.points.first.dx, stroke.points.first.dy);
      for (int i = 1; i < stroke.points.length; i++) {
        path.lineTo(stroke.points[i].dx, stroke.points[i].dy);
      }
      canvas.drawPath(path, paint);
    }

    for (final stroke in overlayStrokes) {
      drawStroke(stroke);
    }
    if (activeStroke != null) {
      drawStroke(activeStroke!);
    }

    // ── LAYER 3: Original Line-Art (ALWAYS ON TOP, NEVER DELETED) ──
    final linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = const Color(0xFF2D3436)
      ..strokeWidth = AppConstants.lineArtStrokeWidth * scale
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    for (final element in elements) {
      canvas.drawPath(element.transformedPath!, linePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CanvasPainter oldDelegate) {
    return true; // Always repaint on state changes
  }
}

/// Hit-testing utility — SPEC.md §5.3.
///
/// Returns the ID of the topmost path under the tap point, or null.
/// Iterates in REVERSE to respect z-order (last drawn = top-most).
String? detectHit(Offset localPosition, List<VectorElement> elements) {
  for (int i = elements.length - 1; i >= 0; i--) {
    final tp = elements[i].transformedPath;
    if (tp != null && tp.contains(localPosition)) {
      return elements[i].id;
    }
  }
  return null;
}

/// Checks if a stroke's path contains the given point within tolerance.
bool strokeContainsPoint(OverlayStroke stroke, Offset point,
    {double tolerance = 20.0}) {
  for (final p in stroke.points) {
    final dist = (p - point).distance;
    if (dist <= tolerance) return true;
  }
  return false;
}
