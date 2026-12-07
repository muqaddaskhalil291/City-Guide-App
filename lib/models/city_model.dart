class City {
  final String id;
  final String name;
  final String country;
  final String description;
  final String imageUrl;
  final double rating;
  final int attractionCount;
  final List<String> highlights;
  final bool isFeatured;

  City({
    required this.id,
    required this.name,
    required this.country,
    required this.description,
    required this.imageUrl,
    required this.rating,
    required this.attractionCount,
    required this.highlights,
    this.isFeatured = false,
  });

  // Convert to JSON (for future API integration)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'country': country,
      'description': description,
      'imageUrl': imageUrl,
      'rating': rating,
      'attractionCount': attractionCount,
      'highlights': highlights,
      'isFeatured': isFeatured,
    };
  }

  // Create from JSON (for future API integration)
  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: json['id'],
      name: json['name'],
      country: json['country'],
      description: json['description'],
      imageUrl: json['imageUrl'],
      rating: (json['rating'] as num).toDouble(),
      attractionCount: json['attractionCount'],
      highlights: List<String>.from(json['highlights']),
      isFeatured: json['isFeatured'] ?? false,
    );
  }
}
