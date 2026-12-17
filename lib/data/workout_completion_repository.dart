import 'package:supabase_flutter/supabase_flutter.dart';

abstract class WorkoutCompletionRepository {
  Future<String?> save({
    required String dayId,
    required bool completed,
    required bool markAllExercises,
    int? feeling,
    String? feedbackMessage,
  });
}

class SupabaseWorkoutCompletionRepository
    implements WorkoutCompletionRepository {
  SupabaseWorkoutCompletionRepository({SupabaseClient? client})
    : _client = client ?? Supabase.instance.client;

  final SupabaseClient _client;

  @override
  Future<String?> save({
    required String dayId,
    required bool completed,
    required bool markAllExercises,
    int? feeling,
    String? feedbackMessage,
  }) async {
    final result = await _client.rpc(
      'save_workout_day_completion',
      params: {
        'p_day_id': dayId,
        'p_completed': completed,
        'p_feeling': feeling,
        'p_feedback_message': feedbackMessage,
        'p_mark_all_exercises': markAllExercises,
      },
    );
    return result?.toString();
  }
}
