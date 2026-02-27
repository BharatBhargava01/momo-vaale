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

  Stall copyWith({
    String? id,
    String? name,
    String? description,
    String? imageUrl,
    double? rating,
    int? reviewCount,
    String? distance,
    String? priceRange,
    List<String>? cuisineTags,
    bool? isOpen,
    String? address,
    String? openingHours,
    String? badge,
    bool? isFavorite,
    double? latitude,
    double? longitude,
  }) {
    return Stall(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      distance: distance ?? this.distance,
      priceRange: priceRange ?? this.priceRange,
      cuisineTags: cuisineTags ?? this.cuisineTags,
      isOpen: isOpen ?? this.isOpen,
      address: address ?? this.address,
      openingHours: openingHours ?? this.openingHours,
      badge: badge ?? this.badge,
      isFavorite: isFavorite ?? this.isFavorite,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }
}
