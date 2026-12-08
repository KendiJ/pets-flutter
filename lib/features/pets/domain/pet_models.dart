// lib/features/pets/domain/pet_models.dart
class PetCategorySummary {
  final String category;
  final String displayName;
  final int breedCount;
  final String coverImage;

  const PetCategorySummary({
    required this.category,
    required this.displayName,
    required this.breedCount,
    required this.coverImage,
  });

  factory PetCategorySummary.fromJson(Map<String, dynamic> json) {
    return PetCategorySummary(
      category: json['category'] as String,
      displayName: json['display_name'] as String,
      breedCount: json['breed_count'] as int,
      coverImage: json['cover_image'] as String,
    );
  }
}

class PetBreed {
  final String id;
  final String category;
  final String breedName;
  final String description;
  final String origin;
  final String lifespan;
  final String temperament;
  final String imageUrl;

  const PetBreed({
    required this.id,
    required this.category,
    required this.breedName,
    required this.description,
    required this.origin,
    required this.lifespan,
    required this.temperament,
    required this.imageUrl,
  });

  factory PetBreed.fromJson(Map<String, dynamic> json) {
    return PetBreed(
      id: json['id'] as String,
      category: json['category'] as String,
      breedName: json['breed_name'] as String,
      description: json['description'] as String,
      origin: json['origin'] as String,
      lifespan: json['lifespan'] as String,
      temperament: json['temperament'] as String,
      imageUrl: json['image_url'] as String,
    );
  }
}