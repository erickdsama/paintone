/// Available canvas tools — SPEC.md §6.5.
enum ToolMode {
  /// Tap to fill an entire path region with the active color.
  bucket,

  /// Pan/drag to draw soft-edged overlay strokes (MaskFilter.blur).
  brush,

  /// Pan/drag to draw textured overlay strokes (ImageShader).
  crayon,

  /// Tap to remove a path fill or the nearest overlay stroke.
  eraser,
}
