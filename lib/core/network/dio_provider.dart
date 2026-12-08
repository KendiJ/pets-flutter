// lib/core/network/dio_provider.dart
import 'dart:io' show Platform;
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/auth/presentation/auth_controller.dart';

String _getBaseUrl() {
  if (kIsWeb) return 'http://localhost:8080/api/v1';
  if (Platform.isAndroid) return 'http://10.0.2.2:8080/api/v1';
  return 'http://localhost:8080/api/v1';
}

final dioProvider = Provider<Dio>((ref) {
  final authState = ref.watch(authControllerProvider);
  final dio = Dio(
    BaseOptions(
      baseUrl: _getBaseUrl(),
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 8),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        final token = authState.value?.token;
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
    ),
  );

  return dio;
});