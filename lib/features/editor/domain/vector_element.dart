import 'dart:ui';

/// Represents a parsed SVG path element for the interactive canvas.
///
/// Each element has an ID (from the SVG or auto-generated) and
/// a `ui.Path` object for rendering and hit-testing.
class VectorElement {
  final String id;
  final Path originalPath;
  Path? transformedPath;

  VectorElement({
    required this.id,
    required this.originalPath,
    this.transformedPath,
  });
}

/// Result of parsing a raw SVG string.
class ParsedSvg {
  final double viewBoxWidth;
  final double viewBoxHeight;
  final List<VectorElement> elements;

  const ParsedSvg({
    required this.viewBoxWidth,
    required this.viewBoxHeight,
    required this.elements,
  });
}
