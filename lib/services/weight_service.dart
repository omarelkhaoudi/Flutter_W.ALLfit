import 'package:supabase_flutter/supabase_flutter.dart';

class WeightEntry {
  final String id;
  final String userId;
  final double weight;
  final DateTime date;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  WeightEntry({
    required this.id,
    required this.userId,
    required this.weight,
    required this.date,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  factory WeightEntry.fromJson(Map<String, dynamic> json) {
    return WeightEntry(
      id: json['id']?.toString() ?? '',
      userId: json['user_id']?.toString() ?? '',
      weight: (json['weight'] as num?)?.toDouble() ?? 0.0,
      date: json['date'] != null
          ? DateTime.parse(json['date'].toString())
          : DateTime.now(),
      notes: json['notes']?.toString(),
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
      'weight': weight,
      'date': date.toIso8601String().split('T')[0],
      'notes': notes,
    };
  }
}

class WeightService {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<List<WeightEntry>> fetchWeightHistory() async {
    final user = _supabase.auth.currentUser;
    if (user == null) throw Exception('Utilisateur non authentifié');

    final response = await _supabase
        .from('weight_entries')
        .select('*')
        .eq('user_id', user.id)
        .order('date', ascending: false);

    if (response == null) return [];

    return (response as List)
        .map((json) => WeightEntry.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<WeightEntry> addWeightEntry(double weight, DateTime date, String? notes) async {
    final user = _supabase.auth.currentUser;
    if (user == null) throw Exception('Utilisateur non authentifié');

    final response = await _supabase
        .from('weight_entries')
        .insert({
          'user_id': user.id,
          'weight': weight,
          'date': date.toIso8601String().split('T')[0],
          'notes': notes,
        })
        .select()
        .single();

    if (response == null) {
      throw Exception('Erreur lors de l\'ajout du poids');
    }

    return WeightEntry.fromJson(response as Map<String, dynamic>);
  }

  Future<void> updateWeightEntry(String id, double weight, DateTime date, String? notes) async {
    await _supabase
        .from('weight_entries')
        .update({
          'weight': weight,
          'date': date.toIso8601String().split('T')[0],
          'notes': notes,
        })
        .eq('id', id);
  }

  Future<void> deleteWeightEntry(String id) async {
    await _supabase.from('weight_entries').delete().eq('id', id);
  }
}
