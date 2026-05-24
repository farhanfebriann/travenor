class DestinationModel {
  final String id;
  final String name;
  final String location;
  final double rating;
  final int reviewCount;
  final double price;
  final String distance;
  final String imageUrl;
  final String description;
  final List<String> galleryImages;
  final String category;

  const DestinationModel({
    required this.id,
    required this.name,
    required this.location,
    required this.rating,
    required this.reviewCount,
    required this.price,
    required this.distance,
    required this.imageUrl,
    required this.description,
    this.galleryImages = const [],
    this.category = 'Nature',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'imageUrl': imageUrl,
      'rating': rating,
      'price': price,
    };
  }

  factory DestinationModel.fromMap(Map<String, dynamic> map) {
    return DestinationModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      location: map['location'] ?? '',
      rating: (map['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: map['reviewCount'] as int? ?? 0,
      price: (map['price'] as num?)?.toDouble() ?? 0.0,
      distance: map['distance'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      description: map['description'] ?? '',
      category: map['category'] ?? 'Nature',
    );
  }
}
