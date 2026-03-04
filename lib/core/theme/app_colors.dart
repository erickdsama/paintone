import 'dart:ui';

/// PaintOne color tokens — SPEC.md §3.2 & §3.3
class AppColors {
  AppColors._();

  // ── Brand ──
  static const Color brandPrimary = Color(0xFF6C63FF);
  static const Color brandSecondary = Color(0xFFFF6584);

  // ── Backgrounds & Surfaces ──
  static const Color bgMain = Color(0xFFF8F9FE);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color canvasBase = Color(0xFFE5E5EA);

  // ── Text ──
  static const Color textDark = Color(0xFF2D3436);
  static const Color textLight = Color(0xFFB2BEC3);

  // ── Kid Color Palette (16 curated colors for canvas tools) ──
  static const List<Color> kidPalette = [
    Color(0xFFFF0000), // Red
    Color(0xFFFF6B35), // Orange
    Color(0xFFFFD700), // Gold Yellow
    Color(0xFFFFFF00), // Yellow
    Color(0xFF7CFC00), // Lawn Green
    Color(0xFF00C853), // Green
    Color(0xFF00BCD4), // Teal
    Color(0xFF2196F3), // Blue
    Color(0xFF3F51B5), // Indigo
    Color(0xFF9C27B0), // Purple
    Color(0xFFFF69B4), // Hot Pink
    Color(0xFFF48FB1), // Light Pink
    Color(0xFF8D6E63), // Brown
    Color(0xFF000000), // Black
    Color(0xFF9E9E9E), // Gray
    Color(0xFFFFFFFF), // White
  ];
}
