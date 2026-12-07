class User {
  final String id;
  final String name;
  final String email;
  final String? profilePicture;
  final List<String> favoriteAttractions;
  final String role; // "user" or "admin"
  final DateTime createdAt;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.profilePicture,
    required this.role,
    List<String>? favoriteAttractions,
    DateTime? createdAt,
  })  : favoriteAttractions = favoriteAttractions ?? [],
        createdAt = createdAt ?? DateTime.now();

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'role': role,
      'profilePicture': profilePicture,
      'favoriteAttractions': favoriteAttractions,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  // Create from JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      role: json['role'] ?? 'user',
      profilePicture: json['profilePicture'],
      favoriteAttractions: List<String>.from(json['favoriteAttractions'] ?? []),
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  // Copy with method
  User copyWith({
    String? id,
    String? name,
    String? email,
    String? profilePicture,
    String? role,
    List<String>? favoriteAttractions,
    DateTime? createdAt,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      profilePicture: profilePicture ?? this.profilePicture,
      favoriteAttractions: favoriteAttractions ?? this.favoriteAttractions,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  // Check if attraction is favorite
  bool isFavorite(String attractionId) {
    return favoriteAttractions.contains(attractionId);
  }

  // Add to favorites
  User addFavorite(String attractionId) {
    if (!favoriteAttractions.contains(attractionId)) {
      return copyWith(
        favoriteAttractions: [...favoriteAttractions, attractionId],
      );
    }
    return this;
  }

  // Remove from favorites
  User removeFavorite(String attractionId) {
    return copyWith(
      favoriteAttractions: favoriteAttractions
          .where((id) => id != attractionId)
          .toList(),
    );
  }
}
