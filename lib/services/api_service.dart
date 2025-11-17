import 'package:dio/dio.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../config/api_config.dart';

class ApiService {
  late final Dio _dio;
  final SupabaseClient _supabase = Supabase.instance.client;

  ApiService() {
    _dio = Dio(BaseOptions(
      baseUrl: ApiConfig.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ));

    // Intercepteur pour ajouter le token d'authentification
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final session = _supabase.auth.currentSession;
        if (session != null) {
          options.headers['Authorization'] = 'Bearer ${session.accessToken}';
        }
        return handler.next(options);
      },
      onError: (error, handler) {
        if (error.response?.statusCode == 401) {
          // Token expiré, déconnecter l'utilisateur
          _supabase.auth.signOut();
        }
        return handler.next(error);
      },
    ));
  }

  // Workouts
  Future<List<Map<String, dynamic>>> getWorkouts() async {
    final response = await _dio.get('/api/workouts');
    return List<Map<String, dynamic>>.from(response.data);
  }

  Future<Map<String, dynamic>> createWorkout(Map<String, dynamic> workout) async {
    final response = await _dio.post('/api/workouts', data: workout);
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> updateWorkout(String id, Map<String, dynamic> updates) async {
    final response = await _dio.put('/api/workouts/$id', data: updates);
    return response.data as Map<String, dynamic>;
  }

  Future<void> deleteWorkout(String id) async {
    await _dio.delete('/api/workouts/$id');
  }

  // Profile
  Future<Map<String, dynamic>> getProfile() async {
    final response = await _dio.get('/api/profile');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> updateProfile(Map<String, dynamic> updates) async {
    final response = await _dio.put('/api/profile', data: updates);
    return response.data as Map<String, dynamic>;
  }

  Future<void> deleteProfile() async {
    await _dio.delete('/api/profile');
  }

  // Auth
  Future<Map<String, dynamic>> getMe() async {
    final response = await _dio.get('/api/auth/me');
    return response.data as Map<String, dynamic>;
  }
}

