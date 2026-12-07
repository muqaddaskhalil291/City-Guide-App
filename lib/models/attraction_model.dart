class Attraction {
  final String id;
  final String cityId;
  final String name;
  final String category; // Restaurant, Hotel, Park, Museum, etc.
  final String description;
  final String imageUrl;
  final double rating;
  final int reviewCount;
  final String address;
  final String phone;
  final String website;
  final String openingHours;
  final double latitude;
  final double longitude;
  final List<String> tags;
  final bool isFavorite;

  Attraction({
    required this.id,
    required this.cityId,
    required this.name,
    required this.category,
    required this.description,
    required this.imageUrl,
    required this.rating,
    required this.reviewCount,
    required this.address,
    required this.phone,
    required this.website,
    required this.openingHours,
    required this.latitude,
    required this.longitude,
    required this.tags,
    this.isFavorite = false,
  });

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'cityId': cityId,
      'name': name,
      'category': category,
      'description': description,
      'imageUrl': imageUrl,
      'rating': rating,
      'reviewCount': reviewCount,
      'address': address,
      'phone': phone,
      'website': website,
      'openingHours': openingHours,
      'latitude': latitude,
      'longitude': longitude,
      'tags': tags,
      'isFavorite': isFavorite,
    };
  }

  // Create from JSON
  factory Attraction.fromJson(Map<String, dynamic> json) {
    return Attraction(
      id: json['id'],
      cityId: json['cityId'],
      name: json['name'],
      category: json['category'],
      description: json['description'],
      imageUrl: json['imageUrl'],
      rating: (json['rating'] as num).toDouble(),
      reviewCount: json['reviewCount'],
      address: json['address'],
      phone: json['phone'],
      website: json['website'],
      openingHours: json['openingHours'],
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      tags: List<String>.from(json['tags']),
      isFavorite: json['isFavorite'] ?? false,
    );
  }

  // Copy with method for updating fields
  Attraction copyWith({
    String? id,
    String? cityId,
    String? name,
    String? category,
    String? description,
    String? imageUrl,
    double? rating,
    int? reviewCount,
    String? address,
    String? phone,
    String? website,
    String? openingHours,
    double? latitude,
    double? longitude,
    List<String>? tags,
    bool? isFavorite,
  }) {
    return Attraction(
      id: id ?? this.id,
      cityId: cityId ?? this.cityId,
      name: name ?? this.name,
      category: category ?? this.category,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      website: website ?? this.website,
      openingHours: openingHours ?? this.openingHours,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      tags: tags ?? this.tags,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
