import 'package:supabase_flutter/supabase_flutter.dart';

class Workout {
  final String id;
  final String userId;
  final String type;
  final int duration;
  final int calories;
  final DateTime createdAt;
  final DateTime updatedAt;

  Workout({
    required this.id,
    required this.userId,
    required this.type,
    required this.duration,
    required this.calories,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Workout.fromJson(Map<String, dynamic> json) {
    return Workout(
      id: json['id']?.toString() ?? '',
      userId: json['user_id']?.toString() ?? '',
      type: json['type']?.toString() ?? '',
      duration: (json['duration'] as num?)?.toInt() ?? 0,
      calories: (json['calories'] as num?)?.toInt() ?? 0,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'].toString())
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'].toString())
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'duration': duration,
      'calories': calories,
    };
  }
}

class WorkoutService {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<List<Workout>> fetchWorkouts() async {
    final user = _supabase.auth.currentUser;
    if (user == null) throw Exception('Utilisateur non authentifié');

    final response = await _supabase
        .from('workouts')
        .select('*')
        .eq('user_id', user.id)
        .order('created_at', ascending: false);

    if (response == null) return [];

    return (response as List)
        .map((json) => Workout.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<Workout> addWorkout(String type, int duration, int calories) async {
    final user = _supabase.auth.currentUser;
    if (user == null) throw Exception('Utilisateur non authentifié');

    final response = await _supabase
        .from('workouts')
        .insert({
          'user_id': user.id,
          'type': type,
          'duration': duration,
          'calories': calories,
        })
        .select()
        .single();

    if (response == null) {
      throw Exception('Erreur lors de l\'ajout de l\'entraînement');
    }

    return Workout.fromJson(response as Map<String, dynamic>);
  }

  Future<void> updateWorkout(String id, String type, int duration, int calories) async {
    await _supabase
        .from('workouts')
        .update({
          'type': type,
          'duration': duration,
          'calories': calories,
        })
        .eq('id', id);
  }

  Future<void> deleteWorkout(String id) async {
    await _supabase.from('workouts').delete().eq('id', id);
  }
}
