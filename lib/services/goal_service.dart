import 'package:supabase_flutter/supabase_flutter.dart';

enum GoalType { calories, workouts, duration, streak, weight }
enum GoalStatus { active, completed, failed, paused }

class Goal {
  final String id;
  final String userId;
  final GoalType type;
  final double targetValue;
  final double currentValue;
  final DateTime? deadline;
  final String? title;
  final String? description;
  final GoalStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;

  Goal({
    required this.id,
    required this.userId,
    required this.type,
    required this.targetValue,
    required this.currentValue,
    this.deadline,
    this.title,
    this.description,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Goal.fromJson(Map<String, dynamic> json) {
    return Goal(
      id: json['id']?.toString() ?? '',
      userId: json['user_id']?.toString() ?? '',
      type: GoalType.values.firstWhere(
        (e) => e.toString().split('.').last == (json['type']?.toString() ?? 'calories'),
        orElse: () => GoalType.calories,
      ),
      targetValue: (json['target_value'] as num?)?.toDouble() ?? 0.0,
      currentValue: (json['current_value'] as num?)?.toDouble() ?? 0.0,
      deadline: json['deadline'] != null
          ? DateTime.parse(json['deadline'].toString())
          : null,
      title: json['title']?.toString(),
      description: json['description']?.toString(),
      status: GoalStatus.values.firstWhere(
        (e) => e.toString().split('.').last == (json['status']?.toString() ?? 'active'),
        orElse: () => GoalStatus.active,
      ),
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
      'type': type.toString().split('.').last,
      'target_value': targetValue,
      'deadline': deadline?.toIso8601String(),
      'title': title,
      'description': description,
      'status': status.toString().split('.').last,
    };
  }

  double get progress => targetValue > 0 ? (currentValue / targetValue * 100).clamp(0, 100) : 0;
}

class GoalService {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<List<Goal>> fetchGoals() async {
    final user = _supabase.auth.currentUser;
    if (user == null) throw Exception('Utilisateur non authentifié');

    final response = await _supabase
        .from('goals')
        .select('*')
        .eq('user_id', user.id)
        .order('created_at', ascending: false);

    if (response == null) return [];

    return (response as List)
        .map((json) => Goal.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<Goal> addGoal(Goal goal) async {
    final user = _supabase.auth.currentUser;
    if (user == null) throw Exception('Utilisateur non authentifié');

    final response = await _supabase
        .from('goals')
        .insert({
          'user_id': user.id,
          ...goal.toJson(),
          'current_value': 0,
        })
        .select()
        .single();

    if (response == null) {
      throw Exception('Erreur lors de l\'ajout de l\'objectif');
    }

    return Goal.fromJson(response as Map<String, dynamic>);
  }

  Future<void> updateGoal(String id, Map<String, dynamic> updates) async {
    await _supabase
        .from('goals')
        .update(updates)
        .eq('id', id);
  }

  Future<void> deleteGoal(String id) async {
    await _supabase.from('goals').delete().eq('id', id);
  }
}
