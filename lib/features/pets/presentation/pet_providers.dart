// lib/features/pets/presentation/pet_providers.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/pet_repository.dart';
import '../domain/pet_models.dart';

final petCategoriesProvider = FutureProvider<List<PetCategorySummary>>((ref) {
  return ref.watch(petRepositoryProvider).fetchCategories();
});

final petsByCategoryProvider =
    FutureProvider.family<List<PetBreed>, String>((ref, category) {
  return ref.watch(petRepositoryProvider).fetchPetsByCategory(category);
});