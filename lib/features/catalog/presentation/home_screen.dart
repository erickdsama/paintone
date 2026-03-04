import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:paintone/core/providers.dart';
import 'package:paintone/core/theme/app_colors.dart';
import 'package:paintone/core/theme/app_typography.dart';
import 'package:paintone/core/constants/app_constants.dart';
import 'package:paintone/features/catalog/domain/catalog_item.dart';

/// Home screen — SPEC.md §6.4.
///
/// Shows category tabs from Firestore + a 2-column grid of coloring drawings.
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String? _selectedCategoryId;

  @override
  Widget build(BuildContext context) {
    final categoriesAsync = ref.watch(categoriesProvider);

    return Scaffold(
      body: SafeArea(
        child: categoriesAsync.when(
          loading: () => const Center(
            child: CircularProgressIndicator(color: AppColors.brandPrimary),
          ),
          error: (e, _) => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.cloud_off_rounded, size: 48, color: AppColors.textLight),
                const SizedBox(height: 12),
                Text('Error al cargar', style: AppTypography.body),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () => ref.invalidate(categoriesProvider),
                  child: const Text('Reintentar'),
                ),
              ],
            ),
          ),
          data: (categories) {
            if (categories.isEmpty) {
              return const Center(child: Text('No hay categorías disponibles'));
            }

            // Auto-select first category
            final selectedId = _selectedCategoryId ?? categories.first.id;

            return CustomScrollView(
              slivers: [
                // ── App Bar ──
                SliverAppBar(
                  pinned: true,
                  backgroundColor: AppColors.surface,
                  title: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: AppColors.brandPrimary,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.palette_rounded,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        'PaintOne',
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                          fontSize: 22,
                        ),
                      ),
                    ],
                  ),
                  actions: [
                    IconButton(
                      icon: const Icon(Icons.settings_rounded),
                      iconSize: AppConstants.undoRedoIconSize,
                      onPressed: () => context.go('/settings'),
                      padding: const EdgeInsets.all(12),
                    ),
                  ],
                ),

                // ── Category Tabs ──
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 80,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppConstants.screenPadding,
                        vertical: 8,
                      ),
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                        final cat = categories[index];
                        final isSelected = cat.id == selectedId;
                        return Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: GestureDetector(
                            onTap: () {
                              setState(() => _selectedCategoryId = cat.id);
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.brandPrimary
                                    : AppColors.surface,
                                borderRadius: BorderRadius.circular(
                                  AppConstants.borderRadius,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: isSelected
                                        ? const Color(0x336C63FF)
                                        : const Color(0x0D000000),
                                    blurRadius: 15,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    _categoryIcon(cat.name),
                                    color: isSelected
                                        ? Colors.white
                                        : AppColors.textDark,
                                    size: 24,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    cat.name,
                                    style: TextStyle(
                                      fontFamily: 'Montserrat',
                                      fontWeight: FontWeight.w600,
                                      color: isSelected
                                          ? Colors.white
                                          : AppColors.textDark,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    '(${cat.itemCount})',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: isSelected
                                          ? Colors.white70
                                          : AppColors.textLight,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                // ── Drawing Grid ──
                _DrawingGrid(categoryId: selectedId),
              ],
            );
          },
        ),
      ),
    );
  }

  IconData _categoryIcon(String name) {
    switch (name.toLowerCase()) {
      case 'animales':
        return Icons.pets;
      case 'dinosaurios':
        return Icons.nature;
      case 'vehículos':
        return Icons.directions_car;
      case 'flores':
        return Icons.local_florist;
      default:
        return Icons.category;
    }
  }
}

/// Grid of catalog items for a single category.
class _DrawingGrid extends ConsumerWidget {
  final String categoryId;
  const _DrawingGrid({required this.categoryId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itemsAsync = ref.watch(catalogItemsProvider(categoryId));

    return itemsAsync.when(
      loading: () => const SliverFillRemaining(
        child: Center(
          child: CircularProgressIndicator(color: AppColors.brandPrimary),
        ),
      ),
      error: (e, _) => SliverFillRemaining(
        child: Center(child: Text('Error: $e')),
      ),
      data: (items) {
        if (items.isEmpty) {
          return const SliverFillRemaining(
            child: Center(child: Text('No hay dibujos en esta categoría')),
          );
        }

        return SliverPadding(
          padding: const EdgeInsets.all(AppConstants.screenPadding),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: AppConstants.interItemSpacing,
              crossAxisSpacing: AppConstants.interItemSpacing,
              childAspectRatio: 0.85,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final item = items[index];
                return _DrawingCard(
                  item: item,
                  onTap: () => context.go('/editor/${item.id}'),
                );
              },
              childCount: items.length,
            ),
          ),
        );
      },
    );
  }
}

/// A single drawing card in the home grid.
class _DrawingCard extends StatelessWidget {
  final CatalogItem item;
  final VoidCallback onTap;

  const _DrawingCard({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0D000000),
              blurRadius: 15,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Thumbnail area
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: AppColors.canvasBase,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(AppConstants.borderRadius),
                  ),
                ),
                child: Center(
                  child: Icon(
                    Icons.palette_outlined,
                    size: 48,
                    color: AppColors.brandPrimary.withOpacity(0.3),
                  ),
                ),
              ),
            ),
            // Info area
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: AppTypography.cardLabel.copyWith(fontSize: 14),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      // Difficulty stars
                      ...List.generate(3, (i) {
                        return Icon(
                          i < item.difficulty
                              ? Icons.star_rounded
                              : Icons.star_outline_rounded,
                          color: i < item.difficulty
                              ? AppColors.brandPrimary
                              : AppColors.textLight,
                          size: 16,
                        );
                      }),
                      const Spacer(),
                      // Path count badge
                      Text(
                        '${item.pathCount} ✏️',
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.textLight,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
