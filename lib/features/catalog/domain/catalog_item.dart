/// Domain entity for a catalog item (drawing).
///
/// Maps to Firestore `paintone_catalog` collection — SPEC.md §4.1.
class CatalogItem {
  final String id;
  final String title;
  final String categoryId;
  final String svgUrl;
  final String thumbnailUrl;
  final int difficulty;
  final int pathCount;
  final double viewBoxWidth;
  final double viewBoxHeight;
  final bool isActive;
  final int fileSizeBytes;
  final DateTime createdAt;

  const CatalogItem({
    required this.id,
    required this.title,
    required this.categoryId,
    required this.svgUrl,
    required this.thumbnailUrl,
    required this.difficulty,
    required this.pathCount,
    required this.viewBoxWidth,
    required this.viewBoxHeight,
    required this.isActive,
    required this.fileSizeBytes,
    required this.createdAt,
  });

  factory CatalogItem.fromFirestore(String docId, Map<String, dynamic> data) {
    final metadata = data['metadata'] as Map<String, dynamic>? ?? {};
    return CatalogItem(
      id: docId,
      title: data['title'] as String? ?? '',
      categoryId: data['category_id'] as String? ?? '',
      svgUrl: data['svg_url'] as String? ?? '',
      thumbnailUrl: data['thumbnail_url'] as String? ?? '',
      difficulty: data['difficulty'] as int? ?? 1,
      pathCount: (metadata['path_count'] as int?) ?? 0,
      viewBoxWidth: (metadata['width'] as num?)?.toDouble() ?? 100,
      viewBoxHeight: (metadata['height'] as num?)?.toDouble() ?? 100,
      isActive: data['is_active'] as bool? ?? false,
      fileSizeBytes: data['file_size_bytes'] as int? ?? 0,
      createdAt: data['created_at'] != null
          ? (data['created_at']).toDate()
          : DateTime.now(),
    );
  }
}
