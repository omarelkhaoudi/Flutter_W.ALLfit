import 'package:supabase_flutter/supabase_flutter.dart';

class Profile {
  final String id;
  final String email;
  final String? username;
  final String? avatarUrl;
  final double? weight;
  final double? taille;
  final String? goal;
  final String? activityLevel;
  final DateTime createdAt;
  final DateTime updatedAt;

  Profile({
    required this.id,
    required this.email,
    this.username,
    this.avatarUrl,
    this.weight,
    this.taille,
    this.goal,
    this.activityLevel,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      id: json['id']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      username: json['username']?.toString(),
      avatarUrl: json['avatar_url']?.toString(),
      weight: json['weight'] != null ? (json['weight'] as num).toDouble() : null,
      taille: json['taille'] != null ? (json['taille'] as num).toDouble() : null,
      goal: json['goal']?.toString(),
      activityLevel: json['activity_level']?.toString(),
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
      'email': email,
      'username': username,
      'avatar_url': avatarUrl,
      'weight': weight,
      'taille': taille,
      'goal': goal,
      'activity_level': activityLevel,
    };
  }
}

class WorkoutStats {
  final int totalWorkouts;
  final int totalCalories;
  final int totalDuration;
  final int avgCalories;

  WorkoutStats({
    required this.totalWorkouts,
    required this.totalCalories,
    required this.totalDuration,
    required this.avgCalories,
  });
}

class ProfileService {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<Profile> fetchProfile() async {
    final user = _supabase.auth.currentUser;
    if (user == null) throw Exception('Utilisateur non authentifié');

    try {
      final response = await _supabase
          .from('profiles')
          .select('*')
          .eq('id', user.id)
          .single();

      if (response == null) {
        throw Exception('Profil non trouvé');
      }

      return Profile.fromJson(response as Map<String, dynamic>);
    } catch (e) {
      // Si le profil n'existe pas, le créer
      final defaultProfile = {
        'id': user.id,
        'email': user.email ?? '',
        'username': user.email?.split('@')[0] ?? 'Utilisateur',
      };

      final response = await _supabase
          .from('profiles')
          .insert(defaultProfile)
          .select()
          .single();

      if (response == null) {
        throw Exception('Erreur lors de la création du profil');
      }

      return Profile.fromJson(response as Map<String, dynamic>);
    }
  }

  Future<WorkoutStats> fetchStats() async {
    final user = _supabase.auth.currentUser;
    if (user == null) throw Exception('Utilisateur non authentifié');

    final response = await _supabase
        .from('workouts')
        .select('duration, calories')
        .eq('user_id', user.id);

    if (response == null) {
      return WorkoutStats(
        totalWorkouts: 0,
        totalCalories: 0,
        totalDuration: 0,
        avgCalories: 0,
      );
    }

    final workouts = response as List;
    final totalWorkouts = workouts.length;
    final totalCalories = workouts.fold<int>(
      0,
      (sum, w) => sum + ((w['calories'] as num?)?.toInt() ?? 0),
    );
    final totalDuration = workouts.fold<int>(
      0,
      (sum, w) => sum + ((w['duration'] as num?)?.toInt() ?? 0),
    );
    final avgCalories = totalWorkouts > 0 ? (totalCalories / totalWorkouts).round() : 0;

    return WorkoutStats(
      totalWorkouts: totalWorkouts,
      totalCalories: totalCalories,
      totalDuration: totalDuration,
      avgCalories: avgCalories,
    );
  }

  Future<void> updateProfile(Map<String, dynamic> updates) async {
    final user = _supabase.auth.currentUser;
    if (user == null) throw Exception('Utilisateur non authentifié');

    await _supabase
        .from('profiles')
        .upsert({
          'id': user.id,
          'email': user.email ?? '',
          ...updates,
        }, onConflict: 'id');
  }

  Future<void> deleteProfile() async {
    final user = _supabase.auth.currentUser;
    if (user == null) throw Exception('Utilisateur non authentifié');

    await _supabase.from('workouts').delete().eq('user_id', user.id);
    await _supabase.from('profiles').delete().eq('id', user.id);
    await _supabase.auth.signOut();
  }
}
