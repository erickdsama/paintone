import 'dart:ui';

import 'package:paintone/features/editor/domain/tool_mode.dart';

/// A single overlay stroke drawn by the brush or crayon tool.
///
/// Stored as a list of points, the stroke color (ARGB int), the
/// tool that created it, and the stroke width.
class OverlayStroke {
  final List<Offset> points;
  final int color;
  final ToolMode tool;
  final double width;

  const OverlayStroke({
    required this.points,
    required this.color,
    required this.tool,
    required this.width,
  });

  /// Creates a copy with an additional point appended.
  OverlayStroke addPoint(Offset point) {
    return OverlayStroke(
      points: [...points, point],
      color: color,
      tool: tool,
      width: width,
    );
  }

  /// JSON serialization for Isar persistence.
  Map<String, dynamic> toJson() => {
        'points': points.map((p) => {'dx': p.dx, 'dy': p.dy}).toList(),
        'color': color,
        'tool': tool.name,
        'width': width,
      };

  /// JSON deserialization for Isar persistence.
  factory OverlayStroke.fromJson(Map<String, dynamic> json) {
    return OverlayStroke(
      points: (json['points'] as List)
          .map((p) => Offset(
                (p['dx'] as num).toDouble(),
                (p['dy'] as num).toDouble(),
              ))
          .toList(),
      color: json['color'] as int,
      tool: ToolMode.values.byName(json['tool'] as String),
      width: (json['width'] as num).toDouble(),
    );
  }
}
