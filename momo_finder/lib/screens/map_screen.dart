import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/theme/app_colors.dart';
import '../data/app_state.dart';
import '../data/mock_data.dart';
import '../models/stall.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final Completer<GoogleMapController> _mapController = Completer();
  Stall? _selectedStall;
  int _selectedFilter = 0;
  MapType _mapType = MapType.normal;

  static const CameraPosition _initialPosition = CameraPosition(
    target: LatLng(MockData.mapCenterLat, MockData.mapCenterLng),
    zoom: 14.5,
  );

  // Combine all stalls that have coordinates
  List<Stall> get _mappableStalls {
    final all = [
      MockData.momoOfTheDay,
      ...MockData.trendingStalls,
      ...MockData.allStalls,
      MockData.mapSelectedStall,
    ];
    var stalls =
        all.where((s) => s.latitude != null && s.longitude != null).toList();

    // Apply filter
    switch (_selectedFilter) {
      case 0: // Open Now
        stalls = stalls.where((s) => s.isOpen).toList();
        break;
      case 1: // Top Rated
        stalls = stalls.where((s) => s.rating >= 4.5).toList();
        break;
      case 2: // Under ₹100
        stalls = stalls.where((s) {
          final price = RegExp(r'\d+').firstMatch(s.priceRange);
          return price != null && int.parse(price.group(0)!) < 100;
        }).toList();
        break;
      case 3: // Spicy
        stalls = stalls
            .where((s) =>
                s.cuisineTags.any((t) => t.toLowerCase().contains('spicy')))
            .toList();
        break;
    }
    return stalls;
  }

  Set<Marker> get _markers {
    return _mappableStalls.map((stall) {
      final isSelected = _selectedStall?.id == stall.id;
      return Marker(
        markerId: MarkerId(stall.id),
        position: LatLng(stall.latitude!, stall.longitude!),
        infoWindow: InfoWindow(
          title: stall.name,
          snippet: '⭐ ${stall.rating} • ${stall.priceRange}',
        ),
        icon: BitmapDescriptor.defaultMarkerWithHue(
          isSelected ? BitmapDescriptor.hueOrange : BitmapDescriptor.hueRed,
        ),
        onTap: () => _onMarkerTapped(stall),
      );
    }).toSet();
  }

  void _onMarkerTapped(Stall stall) async {
    setState(() => _selectedStall = stall);
    final controller = await _mapController.future;
    controller.animateCamera(
      CameraUpdate.newLatLngZoom(
        LatLng(stall.latitude!, stall.longitude!),
        16,
      ),
    );
  }

  void _goToMyLocation() async {
    final controller = await _mapController.future;
    controller.animateCamera(
      CameraUpdate.newCameraPosition(_initialPosition),
    );
  }

  void _toggleMapType() {
    setState(() {
      _mapType =
          _mapType == MapType.normal ? MapType.satellite : MapType.normal;
    });
  }

  @override
  void initState() {
    super.initState();
    _selectedStall = MockData.mapSelectedStall;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Stack(
        children: [
          // ── Google Map ──
          GoogleMap(
            initialCameraPosition: _initialPosition,
            markers: _markers,
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            mapToolbarEnabled: false,
            mapType: _mapType,
            onMapCreated: (controller) {
              if (!_mapController.isCompleted) {
                _mapController.complete(controller);
              }
            },
            onTap: (_) => setState(() => _selectedStall = null),
            style: _mapStyle,
          ),

          // ── Top search bar ──
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 12,
                left: 16,
                right: 16,
                bottom: 12,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withValues(alpha: 0.95),
                    Colors.white.withValues(alpha: 0.0),
                  ],
                ),
              ),
              child: Column(
                children: [
                  // Search bar
                  Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceLight,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(left: 14),
                          child: Icon(Icons.search,
                              color: AppColors.primary, size: 22),
                        ),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Text(
                            'Find momo stalls near you...',
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.tune,
                              color: AppColors.textSecondary, size: 20),
                          onPressed: () {
                            showModalBottomSheet(
                              context: context,
                              shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(16)),
                              ),
                              builder: (ctx) => Padding(
                                padding: const EdgeInsets.all(20),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Map Filters',
                                        style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w700)),
                                    const SizedBox(height: 16),
                                    ListTile(
                                      leading: const Icon(Icons.access_time,
                                          color: AppColors.primary),
                                      title: const Text('Open Now'),
                                      onTap: () {
                                        setState(() => _selectedFilter = 0);
                                        Navigator.pop(ctx);
                                      },
                                    ),
                                    ListTile(
                                      leading: const Icon(Icons.star,
                                          color: AppColors.primary),
                                      title: const Text('Top Rated'),
                                      onTap: () {
                                        setState(() => _selectedFilter = 1);
                                        Navigator.pop(ctx);
                                      },
                                    ),
                                    ListTile(
                                      leading: const Icon(Icons.currency_rupee,
                                          color: AppColors.primary),
                                      title: const Text('Under ₹100'),
                                      onTap: () {
                                        setState(() => _selectedFilter = 2);
                                        Navigator.pop(ctx);
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Quick filters
                  SizedBox(
                    height: 32,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _MapFilterChip(
                          label: 'Open Now',
                          isActive: _selectedFilter == 0,
                          onTap: () => setState(() => _selectedFilter = 0),
                        ),
                        const SizedBox(width: 8),
                        _MapFilterChip(
                          label: 'Top Rated',
                          isActive: _selectedFilter == 1,
                          onTap: () => setState(() => _selectedFilter = 1),
                        ),
                        const SizedBox(width: 8),
                        _MapFilterChip(
                          label: 'Under ₹100',
                          isActive: _selectedFilter == 2,
                          onTap: () => setState(() => _selectedFilter = 2),
                        ),
                        const SizedBox(width: 8),
                        _MapFilterChip(
                          label: 'Spicy',
                          isActive: _selectedFilter == 3,
                          onTap: () => setState(() => _selectedFilter = 3),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── FABs (My Location + Layers) ──
          Positioned(
            right: 16,
            bottom: _selectedStall != null ? 290 : 90,
            child: Column(
              children: [
                _MapFab(
                  icon: Icons.my_location,
                  onTap: _goToMyLocation,
                ),
                const SizedBox(height: 12),
                _MapFab(
                  icon:
                      _mapType == MapType.satellite ? Icons.map : Icons.layers,
                  onTap: _toggleMapType,
                ),
              ],
            ),
          ),

          // ── Bottom Card ──
          if (_selectedStall != null)
            Positioned(
              left: 16,
              right: 16,
              bottom: 90,
              child: _SelectedStallCard(stall: _selectedStall!),
            ),
        ],
      ),
    );
  }

  // Subtle map style — can be further customized
  static const String _mapStyle = '[]';
}

// ── Selected Stall Bottom Card ──
class _SelectedStallCard extends StatelessWidget {
  final Stall stall;

  const _SelectedStallCard({required this.stall});

  Future<void> _openDirections(BuildContext context) async {
    if (stall.latitude != null && stall.longitude != null) {
      final url = Uri.parse(
          'https://www.google.com/maps/dir/?api=1&destination=${stall.latitude},${stall.longitude}');
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isFav = appState.isFavorite(stall.id);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          Container(
            width: 48,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.slate200,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Stall image
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: CachedNetworkImage(
                      imageUrl: stall.imageUrl,
                      width: 88,
                      height: 88,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 5, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.9),
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(8),
                        ),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.local_fire_department,
                              color: AppColors.primary, size: 10),
                          SizedBox(width: 2),
                          Text('Hot',
                              style: TextStyle(
                                  fontSize: 9, fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 14),
              // Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            stall.name,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => appState.toggleFavorite(stall.id),
                          child: Icon(
                            isFav ? Icons.favorite : Icons.favorite_border,
                            color:
                                isFav ? AppColors.primary : AppColors.slate400,
                            size: 20,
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
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 3),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF0FDF4),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.star,
                                  size: 12, color: Color(0xFF15803D)),
                              const SizedBox(width: 3),
                              Text(
                                '${stall.rating}',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF15803D),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text('•',
                            style: TextStyle(color: AppColors.textSecondary)),
                        const SizedBox(width: 8),
                        Text(stall.distance,
                            style: const TextStyle(
                                fontSize: 12, fontWeight: FontWeight.w500)),
                        const SizedBox(width: 8),
                        const Text('•',
                            style: TextStyle(color: AppColors.textSecondary)),
                        const SizedBox(width: 8),
                        Text(stall.priceRange,
                            style: const TextStyle(
                                fontSize: 12, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          // Buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _openDirections(context),
                  icon: const Icon(Icons.directions, size: 18),
                  label: const Text('Directions'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    elevation: 4,
                    shadowColor: AppColors.primary.withValues(alpha: 0.3),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, '/stall-details',
                        arguments: stall);
                  },
                  icon: const Icon(Icons.restaurant_menu, size: 18),
                  label: const Text('View Menu'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.textPrimary,
                    backgroundColor: AppColors.backgroundLight,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    side: BorderSide.none,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MapFilterChip extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback? onTap;

  const _MapFilterChip({
    required this.label,
    this.isActive = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primary : AppColors.surfaceLight,
          borderRadius: BorderRadius.circular(999),
          boxShadow: [
            BoxShadow(
              color: isActive
                  ? AppColors.primary.withValues(alpha: 0.3)
                  : Colors.black.withValues(alpha: 0.05),
              blurRadius: 6,
            ),
          ],
          border: isActive
              ? null
              : Border.all(color: AppColors.slate200.withValues(alpha: 0.5)),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
            color: isActive ? Colors.white : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}

class _MapFab extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const _MapFab({required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: AppColors.surfaceLight,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(icon, color: AppColors.textPrimary),
      ),
    );
  }
}
