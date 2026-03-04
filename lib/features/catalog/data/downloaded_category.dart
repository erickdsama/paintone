import 'package:isar/isar.dart';

part 'downloaded_category.g.dart';

/// Tracks which categories have been downloaded locally — SPEC.md §4.2.
@collection
class DownloadedCategory {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String categoryId;

  late String name;

  /// Local file path to cached category icon.
  late String iconPath;

  late int itemCount;
  late DateTime downloadedAt;
  late DateTime lastSyncedAt;
}
