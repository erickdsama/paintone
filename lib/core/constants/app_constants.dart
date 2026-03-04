/// PaintOne app-wide constants — SPEC.md §3.4
class AppConstants {
  AppConstants._();

  // ── Layout Geometry ──
  static const double borderRadius = 16.0;
  static const double bottomSheetRadius = 24.0;
  static const double screenPadding = 16.0;
  static const double interItemSpacing = 12.0;

  // ── Touch Targets (Kid-Friendly) ──
  static const double minTouchTarget = 56.0;
  static const double colorSwatchSize = 48.0;
  static const double toolIconSize = 32.0;
  static const double undoRedoIconSize = 40.0;

  // ── Canvas ──
  static const double defaultStrokeWidth = 12.0;
  static const double minStrokeWidth = 4.0;
  static const double maxStrokeWidth = 24.0;
  static const double lineArtStrokeWidth = 2.0;

  // ── Auto-Save ──
  static const int saveDebounceMs = 2000;

  // ── SVG Auto-ID Prefix ──
  static const String autoIdPrefix = 'pt_auto_';

  // ── Firestore Collections ──
  static const String catalogCollection = 'paintone_catalog';
  static const String categoriesCollection = 'paintone_categories';
  static const String usersCollection = 'paintone_users';

  // ── Celebration ──
  static const int celebrationDurationMs = 3000;
}
