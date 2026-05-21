class Game {
  final String id;
  final String name;
  final String released;
  final String backgroundImage;
  final double rating;
  final int ratingsCount;
  final int reviewsCount;
  final String updatedAt;

  Game({
    required this.id,
    required this.name,
    required this.released,
    required this.backgroundImage,
    required this.rating,
    required this.ratingsCount,
    required this.reviewsCount,
    required this.updatedAt,
  });

  factory Game.fromJson(Map<String, dynamic> json) {
    return Game(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? 'Unknown Game',
      released: json['released'] ?? '-',
      backgroundImage: json['background_image'] ?? 'https://via.placeholder.com/150',
      rating: (json['rating'] ?? 0).toDouble(),
      ratingsCount: json['ratings_count'] ?? 0,
      reviewsCount: json['reviews_count'] ?? 0,
      updatedAt: json['updated_at'] ?? '-',
    );
  }
}