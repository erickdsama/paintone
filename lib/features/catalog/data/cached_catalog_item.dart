import 'package:isar/isar.dart';

part 'cached_catalog_item.g.dart';

/// Local Isar cache for catalog items — SPEC.md §4.2.
///
/// Downloaded SVGs are stored locally for offline access.
@collection
class CachedCatalogItem {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String catalogItemId;

  late String categoryId;
  late String title;
  late int difficulty;

  /// Full SVG string stored locally for the canvas.
  late String svgData;

  /// Local file path to cached thumbnail.
  late String thumbnailPath;

  late int pathCount;
  late double viewBoxWidth;
  late double viewBoxHeight;

  late DateTime cachedAt;
}
