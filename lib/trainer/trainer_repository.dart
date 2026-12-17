import 'dart:typed_data';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../notifications/push_notification_service.dart';
import '../data/trainee_final_week.dart';
import 'trainer_models.dart';
import 'pdf/trainer_pdf_import.dart';
import 'pdf/trainer_pdf_storage.dart';

class TrainerRepository {
  TrainerRepository([SupabaseClient? client])
    : _client = client ?? Supabase.instance.client;

  final SupabaseClient _client;

  String get _userId {
    final id = _client.auth.currentUser?.id;
    if (id == null) throw StateError('No authenticated user');
    return id;
  }

  Future<TrainerProfile?> currentTrainer() async {
    final row = await _client
        .from('trainers')
        .select('id, name')
        .eq('id', _userId)
        .maybeSingle();
    return row == null ? null : TrainerProfile.fromMap(row);
  }

  Future<List<TrainerTrainee>> loadTrainees() async {
    final rows = await _client
        .from('trainees')
        .select(
          'id, name, weight, height, profile_image_url, trainee_trainers!inner(trainer_id, coach_tip, trainer_notes)',
        )
        .eq('trainee_trainers.trainer_id', _userId)
        .order('name');
    final raw = List<Map<String, dynamic>>.from(rows);
    final ids = raw.map((e) => e['id'] as String).toList();
    if (ids.isEmpty) return const [];
    final month = await _client.rpc('current_payment_month') as String;
    final activePlans = await _client
        .from('workout_plans')
        .select(
          'trainee_id, starts_on, created_at, workout_plan_days(days(week, completed))',
        )
        .inFilter('trainee_id', ids)
        .eq('status', 'active')
        .order('starts_on', ascending: false)
        .order('created_at', ascending: false);
    final activePlanCounts = <String, int>{};
    final finalWeekByTrainee = <String, bool>{};
    for (final row in activePlans) {
      final id = row['trainee_id'] as String;
      activePlanCounts[id] = (activePlanCounts[id] ?? 0) + 1;
      // Ordered newest first: use the same active plan as the trainee's aura.
      finalWeekByTrainee.putIfAbsent(id, () => isFinalTrainingWeekForPlan(row));
    }

    final paymentRows = await _client
        .from('trainee_monthly_payments')
        .select('trainee_id, paid, amount, notes')
        .eq('month_start', month)
        .inFilter('trainee_id', ids);
    final payments = {
      for (final row in List<Map<String, dynamic>>.from(paymentRows))
        row['trainee_id'] as String: row,
    };

    final exerciseRows = await _client
        .from('day_exercises')
        .select(
          'completed, days!inner(workout_plan_days!inner(workout_plans!inner(trainee_id)))',
        )
        .eq('days.workout_plan_days.workout_plans.status', 'active')
        .inFilter('days.workout_plan_days.workout_plans.trainee_id', ids);
    final progress = <String, List<int>>{};
    for (final row in List<Map<String, dynamic>>.from(exerciseRows)) {
      final days = trainerRelationRow(row['days']);
      final links = trainerRelationRows(days?['workout_plan_days']);
      if (links.isEmpty) continue;
      final plan = trainerRelationRow(links.first['workout_plans']);
      final traineeId = plan?['trainee_id'] as String?;
      if (traineeId == null) continue;
      final counts = progress.putIfAbsent(traineeId, () => [0, 0]);
      counts[1]++;
      if (row['completed'] == true) counts[0]++;
    }

    return raw.map((row) {
      final id = row['id'] as String;
      final assignments = trainerRelationRows(row['trainee_trainers']);
      final assignment = assignments.firstWhere(
        (item) => item['trainer_id'] == _userId,
        orElse: () => <String, dynamic>{},
      );
      final payment = payments[id];
      final counts = progress[id] ?? const [0, 0];
      final profileImageUrl = (row['profile_image_url'] as String?)?.trim();
      return TrainerTrainee(
        id: id,
        name: (row['name'] as String?)?.trim().isNotEmpty == true
            ? row['name'] as String
            : id.substring(0, 8),
        weight: (row['weight'] as num?)?.toDouble(),
        height: (row['height'] as num?)?.toDouble(),
        paid: payment?['paid'] == true,
        activePlanCount: activePlanCounts[id] ?? 0,
        isInFinalWeek: finalWeekByTrainee[id] ?? false,
        paymentMonth: month,
        paymentAmount: (payment?['amount'] as num?)?.toDouble(),
        paymentNotes: (payment?['notes'] as String?) ?? '',
        coachTip: (assignment['coach_tip'] as String?) ?? '',
        trainerNotes: (assignment['trainer_notes'] as String?) ?? '',
        completedExercises: counts[0],
        totalExercises: counts[1],
        profileImageUrl: profileImageUrl == null || profileImageUrl.isEmpty
            ? null
            : profileImageUrl,
      );
    }).toList();
  }

  Future<List<TrainerFeedback>> loadFeedback(
    List<TrainerTrainee> trainees,
  ) async {
    if (trainees.isEmpty) return const [];
    final names = {for (final trainee in trainees) trainee.id: trainee.name};
    final rows = await _client
        .from('trainee_feedbacks')
        .select(
          'id, trainee_id, message, created_at, read_at, answer_message, answered_at, feeling',
        )
        .inFilter('trainee_id', names.keys.toList())
        .order('created_at', ascending: false)
        .limit(200);
    return List<Map<String, dynamic>>.from(
      rows,
    ).map((row) => _feedbackFromMap(row, names)).toList();
  }

  Future<int> unreadFeedbackCount() async {
    final assignmentRows = await _client
        .from('trainee_trainers')
        .select('trainee_id')
        .eq('trainer_id', _userId);
    final traineeIds = List<Map<String, dynamic>>.from(
      assignmentRows,
    ).map((row) => row['trainee_id'] as String).toList();
    if (traineeIds.isEmpty) return 0;

    return _client
        .from('trainee_feedbacks')
        .count(CountOption.exact)
        .inFilter('trainee_id', traineeIds)
        .isFilter('read_at', null);
  }

  TrainerFeedback _feedbackFromMap(
    Map<String, dynamic> row,
    Map<String, String> names,
  ) => TrainerFeedback(
    id: row['id']!,
    traineeId: row['trainee_id'] as String,
    traineeName:
        names[row['trainee_id']] ??
        (row['trainee_id'] as String).substring(0, 8),
    message: (row['message'] as String?) ?? '',
    createdAt: DateTime.tryParse((row['created_at'] as String?) ?? ''),
    readAt: DateTime.tryParse((row['read_at'] as String?) ?? ''),
    answer: (row['answer_message'] as String?) ?? '',
    answeredAt: DateTime.tryParse((row['answered_at'] as String?) ?? ''),
    feeling: (row['feeling'] as num?)?.toInt(),
  );

  Future<void> setFeedbackRead(Object id, bool value) async {
    final rows = await _client
        .from('trainee_feedbacks')
        .update({
          'read_at': value ? DateTime.now().toUtc().toIso8601String() : null,
        })
        .eq('id', id)
        .select('id, read_at');
    final updated = List<Map<String, dynamic>>.from(rows);
    if (updated.length != 1 || (updated.single['read_at'] != null) != value) {
      throw StateError('The feedback read status was not saved.');
    }
  }

  Future<void> answerFeedback(Object id, String answer) async {
    final result = await _client
        .from('trainee_feedbacks')
        .update({
          'answer_message': answer,
          'answered_at': DateTime.now().toUtc().toIso8601String(),
          'read_at': DateTime.now().toUtc().toIso8601String(),
        })
        .eq('id', id)
        .isFilter('answered_at', null)
        .select('id');
    if ((result as List).isEmpty) {
      throw StateError('This feedback was already answered.');
    }
    await PushNotificationService.instance.notifyEvent(
      'trainer_feedback_answered',
      id,
    );
  }

  Future<void> deleteFeedback(Object id) =>
      _client.from('trainee_feedbacks').delete().eq('id', id);

  Future<void> saveCoachFields(
    String traineeId, {
    required String coachTip,
    required String trainerNotes,
  }) async {
    final current = await _client
        .from('trainee_trainers')
        .select('coach_tip')
        .eq('trainee_id', traineeId)
        .eq('trainer_id', _userId)
        .maybeSingle();
    final nextCoachTip = coachTip.trim();
    final coachTipChanged =
        ((current?['coach_tip'] as String?) ?? '').trim() != nextCoachTip;
    await _client
        .from('trainee_trainers')
        .update({
          'coach_tip': nextCoachTip.isEmpty ? null : nextCoachTip,
          'trainer_notes': trainerNotes.trim().isEmpty
              ? null
              : trainerNotes.trim(),
        })
        .eq('trainee_id', traineeId)
        .eq('trainer_id', _userId);
    if (coachTipChanged) {
      await PushNotificationService.instance.notifyEvent(
        'trainer_coach_tip_updated',
        traineeId,
      );
    }
  }

  Future<void> savePayment(
    String traineeId, {
    required bool paid,
    double? amount,
    String? notes,
  }) async {
    final normalizedNotes = notes?.trim() ?? '';
    if (normalizedNotes.length > 2000) {
      throw ArgumentError('Payment notes cannot exceed 2000 characters.');
    }
    if (amount != null && (!amount.isFinite || amount < 0)) {
      throw ArgumentError('Invalid payment amount');
    }
    final paymentId = await _client.rpc(
      'save_monthly_payment',
      params: {
        'p_trainee_id': traineeId,
        'p_paid': paid,
        'p_amount': amount,
        'p_notes': normalizedNotes,
      },
    );
    await PushNotificationService.instance.notifyEvent(
      'trainer_payment_updated',
      paymentId as String,
    );
  }

  Future<TrainerProgramData> loadProgram(
    TrainerTrainee trainee,
    List<TrainerTrainee> allTrainees,
  ) async {
    final results = await Future.wait([
      _client
          .from('workout_plans')
          .select('id, title, status, starts_on, notes, created_at')
          .eq('trainee_id', trainee.id)
          .order('starts_on', ascending: false)
          .order('created_at', ascending: false),
      _client
          .from('days')
          .select(
            'id, title, week, week_title, day_code, notes, completed, completed_at, workout_plan_days!inner(plan_id, position, workout_plans!inner(trainee_id)), day_exercises(id, exercise, duration_minutes, notes, trainee_notes, exercise_feedback, completed, completed_reps, position), completion_feedback:trainee_feedbacks!trainee_feedbacks_day_id_fkey(feeling)',
          )
          .eq('workout_plan_days.workout_plans.trainee_id', trainee.id)
          .eq('completion_feedback.trainee_id', trainee.id)
          .eq('completion_feedback.feedback_type', 'workout_completion')
          .order('week'),
      _client
          .from('max_tests')
          .select(
            'id, exercise_id, exercise, value, unit, recorded_at, created_at, max_test_trainer_notes(notes)',
          )
          .eq('trainee_id', trainee.id)
          .order('recorded_at', ascending: false)
          .order('created_at', ascending: false)
          .order('id', ascending: false),
      _client
          .from('trainee_weight_logs')
          .select('id, weight, recorded_at, notes')
          .eq('trainee_id', trainee.id)
          .order('recorded_at', ascending: false),
      _client
          .from('trainee_monthly_payments')
          .select('id, month_start, paid, paid_at, amount, notes')
          .eq('trainee_id', trainee.id)
          .order('month_start', ascending: false),
      _client
          .from('trainee_height_logs')
          .select('id, height, recorded_at, notes')
          .eq('trainee_id', trainee.id)
          .order('recorded_at', ascending: false),
    ]);
    final feedback = (await loadFeedback(
      allTrainees,
    )).where((item) => item.traineeId == trainee.id).toList();
    final maxTests = List<Map<String, dynamic>>.from(results[2] as List).map((
      row,
    ) {
      final privateNotes = trainerRelationRow(
        row['max_test_trainer_notes'],
      )?['notes'];
      return <String, dynamic>{...row, 'trainer_notes': privateNotes};
    }).toList();
    return TrainerProgramData(
      plans: List<Map<String, dynamic>>.from(results[0] as List),
      days: List<Map<String, dynamic>>.from(results[1] as List),
      maxTests: maxTests,
      weightLogs: List<Map<String, dynamic>>.from(results[3] as List),
      payments: List<Map<String, dynamic>>.from(results[4] as List),
      heightLogs: List<Map<String, dynamic>>.from(results[5] as List),
      feedback: feedback,
    );
  }

  Future<void> addMaxTest(
    String traineeId, {
    required String? exerciseId,
    required String exercise,
    required double value,
    required String unit,
    required DateTime recordedAt,
    String notes = '',
  }) async {
    final trimmedExercise = exercise.trim();
    final normalizedUnit = unit.trim().toLowerCase();
    if (trimmedExercise.isEmpty) {
      throw ArgumentError('Exercise is required.');
    }
    if (!value.isFinite || value <= 0) {
      throw ArgumentError('Value must be greater than zero.');
    }
    if (!const {'kg', 'reps', 'seconds', 'minutes'}.contains(normalizedUnit)) {
      throw ArgumentError('Invalid unit.');
    }
    final normalizedNotes = _validateMaxTestNotes(notes);
    final inserted = await _client
        .from('max_tests')
        .insert({
          'trainee_id': traineeId,
          'exercise_id': exerciseId,
          'exercise': trimmedExercise,
          'value': value,
          'unit': normalizedUnit,
          'recorded_at': _dateOnly(recordedAt),
        })
        .select('id')
        .single();
    final maxTestId = inserted['id'];
    if (maxTestId == null) {
      throw StateError('The max test was not saved.');
    }
    if (normalizedNotes.isNotEmpty) {
      try {
        await _client.from('max_test_trainer_notes').insert({
          'max_test_id': maxTestId,
          'notes': normalizedNotes,
        });
      } catch (_) {
        await _client.from('max_tests').delete().eq('id', maxTestId);
        rethrow;
      }
    }
  }

  Future<void> saveMaxTestTrainerNotes(Object maxTestId, String notes) async {
    final normalizedNotes = _validateMaxTestNotes(notes);
    if (normalizedNotes.isEmpty) {
      await _client
          .from('max_test_trainer_notes')
          .delete()
          .eq('max_test_id', maxTestId);
      return;
    }
    await _client.from('max_test_trainer_notes').upsert({
      'max_test_id': maxTestId,
      'notes': normalizedNotes,
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    }, onConflict: 'max_test_id');
  }

  static String _validateMaxTestNotes(String notes) {
    final normalized = notes.trim();
    if (normalized.length > 2000) {
      throw ArgumentError('Max test notes cannot exceed 2000 characters.');
    }
    return normalized;
  }

  Future<void> deleteMaxTest(Object id) async {
    final rows = await _client
        .from('max_tests')
        .delete()
        .eq('id', id)
        .select('id');
    if ((rows as List).length != 1) {
      throw StateError('The max test was not deleted.');
    }
  }

  static String _dateOnly(DateTime value) =>
      '${value.year.toString().padLeft(4, '0')}-'
      '${value.month.toString().padLeft(2, '0')}-'
      '${value.day.toString().padLeft(2, '0')}';

  Future<void> addWeight(String traineeId, double weight, String notes) =>
      _client.from('trainee_weight_logs').insert({
        'trainee_id': traineeId,
        'weight': weight,
        'recorded_at': DateTime.now().toIso8601String().substring(0, 10),
        'notes': notes.trim().isEmpty ? null : notes.trim(),
      });

  Future<void> addHeight(String traineeId, double height, String notes) =>
      _client.from('trainee_height_logs').insert({
        'trainee_id': traineeId,
        'weight': height,
        'recorded_at': DateTime.now().toIso8601String().substring(0, 10),
        'notes': notes.trim().isEmpty ? null : notes.trim(),
      });

  Future<void> createPlan(
    String traineeId, {
    required String title,
    required String status,
    String? startsOn,
    String? notes,
  }) async {
    final inserted = await _client
        .from('workout_plans')
        .insert({
          'trainee_id': traineeId,
          'title': title,
          'status': status,
          'starts_on': startsOn,
          'notes': notes,
        })
        .select('id')
        .single();
    await PushNotificationService.instance.notifyEvent(
      'trainer_plan_updated',
      inserted['id']!,
    );
  }

  Future<void> createImportedPlan(
    String traineeId,
    TrainerPdfPlan imported,
    Uint8List originalPdf,
  ) async {
    if (!isValidWorkoutPlanPdf(originalPdf)) {
      throw const FormatException('The selected workout PDF is invalid.');
    }
    Object? planId;
    String? pdfStoragePath;
    var pdfUploadAttempted = false;
    var dayIds = <Object>[];
    try {
      final plan = await _client
          .from('workout_plans')
          .insert({
            'trainee_id': traineeId,
            'title': imported.name,
            'status': 'active',
            'starts_on': DateTime.now().toIso8601String().substring(0, 10),
            'notes': null,
          })
          .select('id')
          .single();
      planId = plan['id'];
      pdfStoragePath = workoutPlanPdfStoragePath(traineeId, planId!);
      await _client.rpc(
        'set_workout_plan_pdf_path',
        params: {'p_plan_id': planId, 'p_pdf_path': pdfStoragePath},
      );
      pdfUploadAttempted = true;
      await _client.storage
          .from(workoutPlanPdfBucket)
          .uploadBinary(
            pdfStoragePath,
            originalPdf,
            fileOptions: const FileOptions(
              contentType: 'application/pdf',
              cacheControl: '0',
            ),
          );

      final dayRows = await _client
          .from('days')
          .insert([
            for (final day in imported.days)
              {
                'week': day.week,
                'week_title': day.weekTitle,
                'day_code': day.dayCode,
                'title': day.title,
                'notes': null,
              },
          ])
          .select('id');
      dayIds = List<Map<String, dynamic>>.from(
        dayRows,
      ).map((row) => row['id'] as Object).toList();

      await _client.from('workout_plan_days').insert([
        for (var index = 0; index < dayIds.length; index++)
          {'plan_id': planId, 'day_id': dayIds[index], 'position': index + 1},
      ]);

      final catalogRows = await _client
          .from('exercises')
          .select('id, slug, name');
      final catalog = List<Map<String, dynamic>>.from(catalogRows);
      Map<String, dynamic>? resolveExercise(String name) {
        final needle = _normalizeExerciseName(name);
        for (final exercise in catalog) {
          final candidates = [
            exercise['name'],
            exercise['slug'],
          ].whereType<String>().map(_normalizeExerciseName);
          if (candidates.contains(needle)) return exercise;
        }
        return null;
      }

      final exerciseRows = <Map<String, dynamic>>[];
      for (var dayIndex = 0; dayIndex < imported.days.length; dayIndex++) {
        final day = imported.days[dayIndex];
        for (var position = 0; position < day.exercises.length; position++) {
          final importedExercise = day.exercises[position];
          final resolved = resolveExercise(importedExercise.name);
          exerciseRows.add({
            'day_id': dayIds[dayIndex],
            'position': position + 1,
            'exercise_id': resolved?['id'],
            'exercise': resolved?['name'] ?? importedExercise.name,
            'notes': importedExercise.notes,
            'completed': false,
            'duration_minutes': null,
          });
        }
      }
      if (exerciseRows.isNotEmpty) {
        await _client.from('day_exercises').insert(exerciseRows);
      }
      await PushNotificationService.instance.notifyEvent(
        'trainer_plan_updated',
        planId,
      );
    } catch (error, stackTrace) {
      Object? cleanupError;
      var pdfRemoved = false;
      var planDeleted = false;
      try {
        if (pdfUploadAttempted && pdfStoragePath != null) {
          await _client.storage.from(workoutPlanPdfBucket).remove([
            pdfStoragePath,
          ]);
          pdfRemoved = true;
        }
        if (planId != null) {
          await _client.rpc(
            'delete_workout_plan',
            params: {'p_plan_id': planId},
          );
          planDeleted = true;
        }
        // Also clean up newly created days if linking failed before the RPC
        // could discover them. Linked days are removed atomically by the RPC.
        if (dayIds.isNotEmpty) {
          await _client.from('days').delete().inFilter('id', dayIds);
        }
      } catch (error) {
        cleanupError = error;
        if (pdfRemoved && !planDeleted && pdfStoragePath != null) {
          try {
            await _client.storage
                .from(workoutPlanPdfBucket)
                .uploadBinary(
                  pdfStoragePath,
                  originalPdf,
                  fileOptions: const FileOptions(
                    contentType: 'application/pdf',
                    cacheControl: '0',
                  ),
                );
          } catch (restoreError) {
            cleanupError = StateError(
              '$error; the original workout PDF could not be restored: '
              '$restoreError',
            );
          }
        }
      }
      if (cleanupError != null) {
        throw StateError(
          'Plan import failed ($error) and cleanup also failed '
          '($cleanupError).',
        );
      }
      Error.throwWithStackTrace(error, stackTrace);
    }
  }

  static String _normalizeExerciseName(String value) =>
      value.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), ' ').trim();

  Future<void> updateDayExercise(
    Object id, {
    required String name,
    required int? durationMinutes,
    required String notes,
    Object? planId,
  }) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw ArgumentError('Exercise name is required.');
    }

    final catalogRows = await _client
        .from('exercises')
        .select('id, slug, name');
    Map<String, dynamic>? matchedExercise;
    final needle = _normalizeExerciseName(trimmedName);
    for (final row in List<Map<String, dynamic>>.from(catalogRows)) {
      final candidates = [
        row['name'],
        row['slug'],
      ].whereType<String>().map(_normalizeExerciseName);
      if (candidates.contains(needle)) {
        matchedExercise = row;
        break;
      }
    }

    final updatedRows = await _client
        .from('day_exercises')
        .update({
          'exercise_id': matchedExercise?['id'],
          'exercise': matchedExercise?['name'] ?? trimmedName,
          'duration_minutes': durationMinutes,
          'notes': notes.trim().isEmpty ? null : notes.trim(),
        })
        .eq('id', id)
        .select('id');
    if ((updatedRows as List).length != 1) {
      throw StateError('The exercise was not updated.');
    }

    if (planId != null) {
      await PushNotificationService.instance.notifyEvent(
        'trainer_plan_updated',
        planId,
      );
    }
  }

  Future<void> deletePlan(Object id) async {
    final plan = await _client
        .from('workout_plans')
        .select('pdf_storage_path')
        .eq('id', id)
        .maybeSingle();
    final pdfPath = plan?['pdf_storage_path'] as String?;
    if (pdfPath == null) {
      await _client.rpc('delete_workout_plan', params: {'p_plan_id': id});
      return;
    }

    final storage = _client.storage.from(workoutPlanPdfBucket);
    final pdfBackup = await storage.download(pdfPath);
    await storage.remove([pdfPath]);
    try {
      await _client.rpc('delete_workout_plan', params: {'p_plan_id': id});
    } catch (error, stackTrace) {
      try {
        await storage.uploadBinary(
          pdfPath,
          pdfBackup,
          fileOptions: const FileOptions(
            contentType: 'application/pdf',
            cacheControl: '0',
          ),
        );
      } catch (restoreError) {
        throw StateError(
          'Plan deletion failed ($error), and its original PDF could not be '
          'restored ($restoreError).',
        );
      }
      Error.throwWithStackTrace(error, stackTrace);
    }
  }
}
