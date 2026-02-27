import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_colors.dart';
import '../data/app_state.dart';
import '../data/mock_data.dart';
import '../models/stall.dart';
import '../widgets/filter_chip_bar.dart';
import '../widgets/search_bar_widget.dart';
import 'search_screen.dart';

class StallListScreen extends StatefulWidget {
  const StallListScreen({super.key});

  @override
  State<StallListScreen> createState() => _StallListScreenState();
}

class _StallListScreenState extends State<StallListScreen> {
  int _selectedFilter = -1; // -1 = All
  final _filterTags = const [
    'Spicy',
    'Veg',
    'Chicken',
    'Open Now',
    'Top Rated'
  ];

  List<Stall> _applyFilters(List<Stall> stalls) {
    if (_selectedFilter < 0) return stalls;
    final tag = _filterTags[_selectedFilter];
    if (tag == 'Open Now') {
      return stalls.where((s) => s.isOpen).toList();
    } else if (tag == 'Top Rated') {
      final sorted = List<Stall>.from(stalls)
        ..sort((a, b) => b.rating.compareTo(a.rating));
      return sorted;
    }
    return stalls
        .where((s) =>
            s.cuisineTags.any((t) => t.toLowerCase() == tag.toLowerCase()))
        .toList();
  }

  void _showSortSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Sort By',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.star, color: AppColors.primary),
              title: const Text('Top Rated'),
              onTap: () {
                setState(() => _selectedFilter = 4);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.access_time, color: AppColors.primary),
              title: const Text('Open Now'),
              onTap: () {
                setState(() => _selectedFilter = 3);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.clear_all, color: AppColors.primary),
              title: const Text('Show All'),
              onTap: () {
                setState(() => _selectedFilter = -1);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final stalls = _applyFilters(MockData.allStalls);

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundLight,
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
        title: const Text('Momo Finder'),
        centerTitle: true,
        actions: [
          IconButton(
              icon: const Icon(Icons.filter_list), onPressed: _showSortSheet),
        ],
      ),
      body: Column(
        children: [
          // Search
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SearchBarWidget(
              hint: 'Search area or stall name',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SearchScreen()),
                );
              },
            ),
          ),
          // Filters
          Padding(
            padding: const EdgeInsets.only(top: 4, bottom: 8),
            child: FilterChipBar(
              labels: _filterTags,
              icons: const [Icons.local_fire_department],
              selectedIndex: _selectedFilter,
              onSelected: (i) {
                setState(() {
                  _selectedFilter = _selectedFilter == i ? -1 : i;
                });
              },
            ),
          ),
          // List
          Expanded(
            child: stalls.isEmpty
                ? const Center(
                    child: Text(
                      'No stalls match this filter',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 100),
                    itemCount: stalls.length,
                    itemBuilder: (context, index) {
                      final stall = stalls[index];
                      return _StallListItem(
                        stall: stall,
                        isFavorite: appState.isFavorite(stall.id),
                        onTap: () {
                          Navigator.pushNamed(context, '/stall-details',
                              arguments: stall);
                        },
                        onFavoriteTap: () {
                          appState.toggleFavorite(stall.id);
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _StallListItem extends StatelessWidget {
  final Stall stall;
  final bool isFavorite;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteTap;

  const _StallListItem({
    required this.stall,
    this.isFavorite = false,
    this.onTap,
    this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.surfaceLight,
          border: Border(
            bottom: BorderSide(color: AppColors.slate100, width: 1),
          ),
        ),
        child: Row(
          children: [
            // Image with status dot
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: CachedNetworkImage(
                    imageUrl: stall.imageUrl,
                    width: 64,
                    height: 64,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(
                        width: 64, height: 64, color: AppColors.slate100),
                    errorWidget: (_, __, ___) => Container(
                        width: 64, height: 64, color: AppColors.slate100),
                  ),
                ),
                Positioned(
                  bottom: -2,
                  right: -2,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                      color: AppColors.surfaceLight,
                      shape: BoxShape.circle,
                    ),
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: stall.isOpen
                            ? AppColors.success
                            : AppColors.slate400,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 14),
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          stall.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 3),
                        decoration: BoxDecoration(
                          color: stall.rating >= 4.5
                              ? const Color(0xFFDCFCE7)
                              : const Color(0xFFFEF9C3),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              stall.rating.toString(),
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: stall.rating >= 4.5
                                    ? const Color(0xFF15803D)
                                    : const Color(0xFFA16207),
                              ),
                            ),
                            const SizedBox(width: 2),
                            Icon(
                              Icons.star,
                              size: 10,
                              color: stall.rating >= 4.5
                                  ? const Color(0xFF15803D)
                                  : const Color(0xFFA16207),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    stall.description,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.slate100,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              stall.isOpen ? Icons.schedule : Icons.near_me,
                              size: 13,
                              color: AppColors.textSecondary,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              stall.distance,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        '~ ${stall.priceRange}',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            // Favorite button
            GestureDetector(
              onTap: onFavoriteTap,
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColors.slate100,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  size: 18,
                  color: isFavorite ? AppColors.primary : AppColors.slate400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
