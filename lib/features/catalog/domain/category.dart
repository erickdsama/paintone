/// Domain entity for a drawing category.
///
/// Maps to Firestore `paintone_categories` collection — SPEC.md §4.1.
class Category {
  final String id;
  final String name;
  final String iconUrl;
  final int displayOrder;
  final int itemCount;
  final int totalSizeBytes;
  final bool isActive;

  const Category({
    required this.id,
    required this.name,
    required this.iconUrl,
    required this.displayOrder,
    required this.itemCount,
    required this.totalSizeBytes,
    required this.isActive,
  });

  factory Category.fromFirestore(String docId, Map<String, dynamic> data) {
    return Category(
      id: docId,
      name: data['name'] as String? ?? '',
      iconUrl: data['icon_url'] as String? ?? '',
      displayOrder: data['display_order'] as int? ?? 0,
      itemCount: data['item_count'] as int? ?? 0,
      totalSizeBytes: data['total_size_bytes'] as int? ?? 0,
      isActive: data['is_active'] as bool? ?? false,
    );
  }

  /// Human-readable size string (e.g., "2.3 MB").
  String get formattedSize {
    if (totalSizeBytes < 1024) return '$totalSizeBytes B';
    if (totalSizeBytes < 1024 * 1024) {
      return '${(totalSizeBytes / 1024).toStringAsFixed(1)} KB';
    }
    return '${(totalSizeBytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}
