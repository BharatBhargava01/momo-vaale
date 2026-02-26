class Stall {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final double rating;
  final int reviewCount;
  final String distance;
  final String priceRange;
  final List<String> cuisineTags;
  final bool isOpen;
  final String? address;
  final String? openingHours;
  final String? badge;
  final bool isFavorite;
  final double? latitude;
  final double? longitude;

  const Stall({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.rating,
    this.reviewCount = 0,
    required this.distance,
    required this.priceRange,
    required this.cuisineTags,
    this.isOpen = true,
    this.address,
    this.openingHours,
    this.badge,
    this.isFavorite = false,
    this.latitude,
    this.longitude,
  });
}
