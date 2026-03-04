import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:paintone/features/catalog/domain/catalog_item.dart';
import 'package:paintone/features/catalog/domain/category.dart';

/// Repository for reading catalog data from Firestore.
class CatalogRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Fetches all active categories ordered by display_order.
  Future<List<Category>> getCategories() async {
    final snap = await _db
        .collection('paintone_categories')
        .where('is_active', isEqualTo: true)
        .orderBy('display_order')
        .get();

    return snap.docs
        .map((doc) => Category.fromFirestore(doc.id, doc.data()))
        .toList();
  }

  /// Fetches all active catalog items for a given category.
  Future<List<CatalogItem>> getItemsByCategory(String categoryId) async {
    final snap = await _db
        .collection('paintone_catalog')
        .where('category_id', isEqualTo: categoryId)
        .where('is_active', isEqualTo: true)
        .get();

    return snap.docs
        .map((doc) => CatalogItem.fromFirestore(doc.id, doc.data()))
        .toList();
  }

  /// Fetches a single catalog item by ID.
  Future<CatalogItem?> getItem(String itemId) async {
    final doc = await _db.collection('paintone_catalog').doc(itemId).get();
    if (!doc.exists) return null;
    return CatalogItem.fromFirestore(doc.id, doc.data()!);
  }

  /// Downloads the raw SVG string from the item's svg_url.
  Future<String> downloadSvg(String svgUrl) async {
    final uri = Uri.parse(svgUrl);
    final client = HttpClient();
    try {
      final request = await client.getUrl(uri);
      final response = await request.close();
      return await response.transform(utf8.decoder).join();
    } finally {
      client.close();
    }
  }
}
