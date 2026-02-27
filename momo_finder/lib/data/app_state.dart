import 'package:flutter/material.dart';
import '../models/stall.dart';
import 'mock_data.dart';

class AppState extends ChangeNotifier {
  // ── Favorites ──
  final Set<String> _favoriteIds = {
    'stall-2', // Darjeeling Momos is pre-favorited
    'fav-1',
    'fav-2',
    'fav-3',
  };

  // ── Cart ──
  final Map<String, int> _cartItems = {};
  int get cartItemCount =>
      _cartItems.values.fold(0, (sum, count) => sum + count);

  // ── Search ──
  String _searchQuery = '';
  String get searchQuery => _searchQuery;
  set searchQuery(String value) {
    _searchQuery = value;
    notifyListeners();
  }

  // ── User Profile ──
  String _userName = 'Priya Momo-Lover';
  String _userLocation = 'New Delhi, India';
  String get userName => _userName;
  String get userLocation => _userLocation;

  void updateProfile(String name, String location) {
    _userName = name;
    _userLocation = location;
    notifyListeners();
  }

  // ── Combined stall list (deduplicated by id) ──
  List<Stall> get allStallsCombined {
    final Map<String, Stall> map = {};
    for (final s in [
      MockData.momoOfTheDay,
      ...MockData.trendingStalls,
      ...MockData.allStalls,
      ...MockData.favoriteStalls,
      MockData.mapSelectedStall,
    ]) {
      map[s.id] = s;
    }
    return map.values.toList();
  }

  // ── Favorites API ──
  bool isFavorite(String stallId) => _favoriteIds.contains(stallId);

  void toggleFavorite(String stallId) {
    if (_favoriteIds.contains(stallId)) {
      _favoriteIds.remove(stallId);
    } else {
      _favoriteIds.add(stallId);
    }
    notifyListeners();
  }

  List<Stall> get favoriteStalls =>
      allStallsCombined.where((s) => _favoriteIds.contains(s.id)).toList();

  // ── Cart API ──
  void addToCart(String itemId) {
    _cartItems[itemId] = (_cartItems[itemId] ?? 0) + 1;
    notifyListeners();
  }

  // ── Search / Filter ──
  List<Stall> searchStalls(String query) {
    if (query.isEmpty) return allStallsCombined;
    final q = query.toLowerCase();
    return allStallsCombined.where((s) {
      return s.name.toLowerCase().contains(q) ||
          s.description.toLowerCase().contains(q) ||
          s.cuisineTags.any((t) => t.toLowerCase().contains(q));
    }).toList();
  }

  List<Stall> filterByTag(List<Stall> stalls, String? tag) {
    if (tag == null || tag.isEmpty) return stalls;
    return stalls
        .where((s) =>
            s.cuisineTags.any((t) => t.toLowerCase() == tag.toLowerCase()))
        .toList();
  }
}
