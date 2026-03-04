import 'dart:ui';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:paintone/core/utils/audio_service.dart';
import 'package:paintone/features/catalog/data/catalog_repository.dart';
import 'package:paintone/features/catalog/domain/catalog_item.dart';
import 'package:paintone/features/catalog/domain/category.dart';
import 'package:paintone/features/editor/domain/editor_state.dart';
import 'package:paintone/features/editor/domain/tool_mode.dart';
import 'package:paintone/features/editor/presentation/editor_state_notifier.dart';

/// ── Auth ──

/// Streams the current Firebase Auth user (null if signed out).
final authProvider = StreamProvider<User?>((ref) {
  return FirebaseAuth.instance.authStateChanges();
});

/// ── Editor ──

/// Editor state for a specific drawing (by catalogItemId).
final editorProvider =
    StateNotifierProvider.family<EditorStateNotifier, EditorState, String>(
  (ref, catalogItemId) => EditorStateNotifier(catalogItemId),
);

/// Currently active canvas tool.
final activeToolProvider = StateProvider<ToolMode>((ref) => ToolMode.bucket);

/// Currently selected color (ARGB).
final activeColorProvider =
    StateProvider<Color>((ref) => const Color(0xFFFF0000));

/// Current brush/crayon stroke width.
final strokeWidthProvider = StateProvider<double>((ref) => 12.0);

/// ── Audio ──

/// Global audio service instance.
final audioServiceProvider = Provider<AudioService>((ref) {
  final service = AudioService();
  ref.onDispose(() => service.dispose());
  return service;
});

/// ── Preferences ──

/// Sound effects enabled toggle.
final soundsEnabledProvider = StateProvider<bool>((ref) => true);

/// Haptic feedback enabled toggle.
final hapticsEnabledProvider = StateProvider<bool>((ref) => true);

/// ── Catalog ──

/// Catalog repository singleton.
final catalogRepositoryProvider = Provider<CatalogRepository>((ref) {
  return CatalogRepository();
});

/// All active categories (fetched once).
final categoriesProvider = FutureProvider<List<Category>>((ref) {
  return ref.read(catalogRepositoryProvider).getCategories();
});

/// Catalog items for a given category.
final catalogItemsProvider =
    FutureProvider.family<List<CatalogItem>, String>((ref, categoryId) {
  return ref.read(catalogRepositoryProvider).getItemsByCategory(categoryId);
});

/// Download raw SVG for a catalog item by its svg_url.
final svgDownloadProvider =
    FutureProvider.family<String, String>((ref, svgUrl) {
  return ref.read(catalogRepositoryProvider).downloadSvg(svgUrl);
});
