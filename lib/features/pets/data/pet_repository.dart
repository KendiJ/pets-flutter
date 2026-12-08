// lib/features/pets/data/pet_repository.dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/dio_provider.dart';
import '../domain/pet_models.dart';

final petRepositoryProvider = Provider<PetRepository>((ref) {
  return PetRepository(ref.watch(dioProvider));
});

class PetRepository {
  final Dio _dio;
  PetRepository(this._dio);

  Future<List<PetCategorySummary>> fetchCategories() async {
    final response = await _dio.get('/pets/categories');
    final list = response.data['categories'] as List<dynamic>;
    return list
        .map((e) => PetCategorySummary.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<PetBreed>> fetchPetsByCategory(String category) async {
    final response = await _dio.get('/pets/categories/$category');
    final list = response.data['pets'] as List<dynamic>;
    return list
        .map((e) => PetBreed.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}