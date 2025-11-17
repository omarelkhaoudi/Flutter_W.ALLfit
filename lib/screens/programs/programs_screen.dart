import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../services/workout_service.dart';

class Program {
  final int id;
  final String title;
  final String description;
  final String duration;
  final String sessions;
  final String difficulty;
  final List<String> exercises;
  final IconData icon;
  final Color color;

  Program({
    required this.id,
    required this.title,
    required this.description,
    required this.duration,
    required this.sessions,
    required this.difficulty,
    required this.exercises,
    required this.icon,
    required this.color,
  });
}

class ProgramsScreen extends StatefulWidget {
  const ProgramsScreen({super.key});

  @override
  State<ProgramsScreen> createState() => _ProgramsScreenState();
}

class _ProgramsScreenState extends State<ProgramsScreen> {
  final _workoutService = WorkoutService();
  bool _isAdding = false;
  int? _addingProgramId;

  final List<Program> _programs = [
    Program(
      id: 1,
      title: 'Programme Perte de Poids',
      description: 'Programme complet pour perdre du poids de manière saine et efficace',
      duration: '8 semaines',
      sessions: '5 séances/semaine',
      difficulty: 'Intermédiaire',
      exercises: [
        'Cardio HIIT (30 min)',
        'Musculation légère (45 min)',
        'Yoga/Récupération (30 min)',
        'Cardio modéré (45 min)',
        'Full body (40 min)',
      ],
      icon: Icons.track_changes_rounded,
      color: Colors.orange,
    ),
    Program(
      id: 2,
      title: 'Programme Musculation',
      description: 'Développez votre masse musculaire avec ce programme structuré',
      duration: '12 semaines',
      sessions: '4 séances/semaine',
      difficulty: 'Avancé',
      exercises: [
        'Pectoraux & Triceps (60 min)',
        'Dos & Biceps (60 min)',
        'Jambes & Fessiers (60 min)',
        'Épaules & Abdominaux (50 min)',
      ],
      icon: Icons.fitness_center_rounded,
      color: Colors.blue,
    ),
    Program(
      id: 3,
      title: 'Programme Cardio Intensif',
      description: 'Améliorez votre endurance cardiovasculaire',
      duration: '6 semaines',
      sessions: '6 séances/semaine',
      difficulty: 'Avancé',
      exercises: [
        'Course à pied (45 min)',
        'Vélo (60 min)',
        'Natation (45 min)',
        'HIIT Cardio (30 min)',
        'Rameur (40 min)',
        'Marche rapide (50 min)',
      ],
      icon: Icons.favorite_rounded,
      color: Colors.red,
    ),
    Program(
      id: 4,
      title: 'Programme Débutant',
      description: 'Commencez votre parcours fitness en douceur',
      duration: '4 semaines',
      sessions: '3 séances/semaine',
      difficulty: 'Débutant',
      exercises: [
        'Échauffement & Cardio léger (30 min)',
        'Musculation complète (40 min)',
        'Étirements & Récupération (25 min)',
      ],
      icon: Icons.star_rounded,
      color: Colors.green,
    ),
    Program(
      id: 5,
      title: 'Programme Full Body',
      description: 'Entraînement complet du corps à chaque séance',
      duration: '10 semaines',
      sessions: '4 séances/semaine',
      difficulty: 'Intermédiaire',
      exercises: [
        'Full Body Circuit (50 min)',
        'Full Body HIIT (40 min)',
        'Full Body Force (55 min)',
        'Full Body Endurance (45 min)',
      ],
      icon: Icons.trending_up_rounded,
      color: Colors.purple,
    ),
    Program(
      id: 6,
      title: 'Programme Récupération Active',
      description: 'Maintien de la forme avec récupération optimale',
      duration: '6 semaines',
      sessions: '3 séances/semaine',
      difficulty: 'Tous niveaux',
      exercises: [
        'Yoga doux (45 min)',
        'Pilates (40 min)',
        'Marche & Étirements (50 min)',
      ],
      icon: Icons.spa_rounded,
      color: Colors.teal,
    ),
  ];

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Débutant':
      case 'Tous niveaux':
        return Colors.green;
      case 'Intermédiaire':
        return Colors.orange;
      case 'Avancé':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Future<void> _startProgram(Program program) async {
    setState(() {
      _isAdding = true;
      _addingProgramId = program.id;
    });

    try {
      int addedCount = 0;
      for (final exercise in program.exercises) {
        final match = RegExp(r'^(.+?)\s*\((\d+)\s*min\)$').firstMatch(exercise);
        if (match != null) {
          final type = match.group(1)?.trim() ?? '';
          final durationStr = match.group(2);
          if (type.isNotEmpty && durationStr != null) {
            final duration = int.tryParse(durationStr);
            if (duration != null && duration > 0) {
              final calories = duration * 7;
              await _workoutService.addWorkout(type, duration, calories);
              addedCount++;
            }
          }
        }
      }

      if (mounted) {
        if (addedCount > 0) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${program.title} ajouté avec succès ! ($addedCount entraînement${addedCount > 1 ? 's' : ''})'),
              backgroundColor: Colors.green,
            ),
          );
          Future.delayed(const Duration(seconds: 1), () {
            if (mounted) context.push('/workouts');
          });
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Aucun entraînement n\'a pu être ajouté'),
              backgroundColor: Colors.orange,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isAdding = false;
          _addingProgramId = null;
        });
      }
    }
  }

  Future<void> _showProgramDetails(Program program) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: program.color.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(program.icon, color: program.color, size: 32),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    program.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              program.description,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: _buildInfoCard(
                    context,
                    Icons.timer_rounded,
                    'Durée',
                    program.duration,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildInfoCard(
                    context,
                    Icons.calendar_today_rounded,
                    'Séances',
                    program.sessions,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _getDifficultyColor(program.difficulty).withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _getDifficultyColor(program.difficulty).withOpacity(0.3),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.flag_rounded,
                    color: _getDifficultyColor(program.difficulty),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Difficulté: ${program.difficulty}',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: _getDifficultyColor(program.difficulty),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Plan d\'entraînement:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 12),
            ...program.exercises.asMap().entries.map((entry) {
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: program.color.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          '${entry.key + 1}',
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            color: program.color,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        entry.value,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _isAdding && _addingProgramId == program.id
                    ? null
                    : () {
                        Navigator.pop(context);
                        _startProgram(program);
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: program.color,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: _isAdding && _addingProgramId == program.id
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Text(
                        'COMMENCER CE PROGRAMME',
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.2,
                          fontSize: 16,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context, IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.grey[600], size: 24),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F0F1E) : const Color(0xFFF5F7FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_rounded, color: isDark ? Colors.white : Colors.black87),
          onPressed: () => context.go('/dashboard'),
        ),
        title: Text(
          'Programmes',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 24,
            color: isDark ? Colors.white : const Color(0xFF1A1A2E),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Choisissez le programme qui correspond à vos objectifs',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 24),
            ..._programs.map((program) => _buildProgramCard(context, program, theme, isDark)),
          ],
        ),
      ),
    );
  }

  Widget _buildProgramCard(BuildContext context, Program program, ThemeData theme, bool isDark) {
    final isAdding = _isAdding && _addingProgramId == program.id;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A2E) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () => _showProgramDetails(program),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header avec gradient
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      program.color,
                      program.color.withOpacity(0.7),
                    ],
                  ),
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(program.icon, color: Colors.white, size: 32),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            program.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            program.description,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Contenu
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Icon(Icons.timer_rounded, size: 16, color: Colors.grey[600]),
                              const SizedBox(width: 4),
                              Text(
                                program.duration,
                                style: TextStyle(color: Colors.grey[600], fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            children: [
                              Icon(Icons.calendar_today_rounded, size: 16, color: Colors.grey[600]),
                              const SizedBox(width: 4),
                              Text(
                                program.sessions,
                                style: TextStyle(color: Colors.grey[600], fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: _getDifficultyColor(program.difficulty).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            program.difficulty,
                            style: TextStyle(
                              color: _getDifficultyColor(program.difficulty),
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        Text(
                          '${program.exercises.length} exercices',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: isAdding
                            ? null
                            : () => _startProgram(program),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: program.color,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: isAdding
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                ),
                              )
                            : const Text(
                                'Commencer ce programme',
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.5,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
