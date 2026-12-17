import 'package:calisync/data/workout_completion_repository.dart';
import 'package:calisync/l10n/app_localizations.dart';
import 'package:calisync/model/workout_day.dart';
import 'package:calisync/pages/training_page.dart';
import 'package:calisync/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late _FakeWorkoutCompletionRepository repository;

  setUp(() {
    repository = _FakeWorkoutCompletionRepository();
  });

  Future<void> pumpTraining(
    WidgetTester tester, {
    List<WorkoutExercise> exercises = const [
      WorkoutExercise(id: 'exercise-1', name: 'Pull-up', isCompleted: true),
    ],
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.theme,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Training(
          day: WorkoutDay(
            id: 'day-1',
            week: 1,
            dayCode: 'A',
            title: 'Pull workout',
            exercises: exercises,
          ),
          completionRepository: repository,
          bypassAccessGate: true,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('requires a feeling before completing a workout', (tester) async {
    await pumpTraining(tester);

    await tester.tap(find.text('Mark as completed'));
    await tester.pump();

    expect(
      find.text('Choose how you feel before completing the workout.'),
      findsOneWidget,
    );
    expect(repository.calls, isEmpty);
  });

  testWidgets('saves the day and feedback in one repository call', (
    tester,
  ) async {
    await pumpTraining(tester);

    await tester.tap(find.text('🙂 Good'));
    await tester.tap(find.text('Mark as completed'));
    await tester.pumpAndSettle();

    expect(repository.calls, hasLength(1));
    final call = repository.calls.single;
    expect(call.dayId, 'day-1');
    expect(call.completed, isTrue);
    expect(call.markAllExercises, isFalse);
    expect(call.feeling, 4);
    expect(call.feedbackMessage, 'Completed Week 1 · A · Pull workout');
    expect(find.text('Workout Completed'), findsOneWidget);
  });

  testWidgets('complete-all is included in the atomic request', (tester) async {
    await pumpTraining(
      tester,
      exercises: const [
        WorkoutExercise(id: 'exercise-1', name: 'Pull-up'),
        WorkoutExercise(id: 'exercise-2', name: 'Dip'),
      ],
    );

    await tester.tap(find.text('😐 Ok'));
    await tester.tap(find.text('Mark as completed'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mark all exercises and workout as complete'));
    await tester.pumpAndSettle();

    expect(repository.calls, hasLength(1));
    expect(repository.calls.single.markAllExercises, isTrue);
    expect(repository.calls.single.feeling, 3);
    expect(find.text('Workout Completed'), findsOneWidget);
  });
}

class _CompletionCall {
  const _CompletionCall({
    required this.dayId,
    required this.completed,
    required this.markAllExercises,
    required this.feeling,
    required this.feedbackMessage,
  });

  final String dayId;
  final bool completed;
  final bool markAllExercises;
  final int? feeling;
  final String? feedbackMessage;
}

class _FakeWorkoutCompletionRepository implements WorkoutCompletionRepository {
  final List<_CompletionCall> calls = [];

  @override
  Future<String?> save({
    required String dayId,
    required bool completed,
    required bool markAllExercises,
    int? feeling,
    String? feedbackMessage,
  }) async {
    calls.add(
      _CompletionCall(
        dayId: dayId,
        completed: completed,
        markAllExercises: markAllExercises,
        feeling: feeling,
        feedbackMessage: feedbackMessage,
      ),
    );
    return null;
  }
}
