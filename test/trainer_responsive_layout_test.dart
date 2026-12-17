import 'package:calisync/trainer/components/trainer_trainee_card.dart';
import 'package:calisync/trainer/pages/trainer_dashboard_page.dart';
import 'package:calisync/trainer/pages/trainer_feedback_page.dart';
import 'package:calisync/trainer/pages/trainer_payments_page.dart';
import 'package:calisync/trainer/pages/trainer_program_page.dart';
import 'package:calisync/trainer/trainer_models.dart';
import 'package:calisync/trainer/trainer_repository.dart';
import 'package:calisync/l10n/app_localizations.dart';
import 'package:calisync/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

final trainee = TrainerTrainee(
  id: '12345678-1234-1234-1234-123456789012',
  name: 'Athlete With A Very Long Display Name',
  weight: 72.5,
  height: 1.75,
  paid: false,
  paymentAmount: 125,
  coachTip: '',
  trainerNotes: '',
  completedExercises: 17,
  totalExercises: 24,
);

final feedback = TrainerFeedback(
  id: 'feedback-1',
  traineeId: trainee.id,
  traineeName: trainee.name,
  message: 'The last workout felt challenging but manageable.',
  createdAt: DateTime(2026, 8, 14),
  readAt: null,
  answer: '',
  answeredAt: null,
);

void main() {
  Future<void> pumpAt(WidgetTester tester, Widget child, Size size) async {
    await tester.binding.setSurfaceSize(size);
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.theme,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: child),
      ),
    );
    await tester.pump();
    expect(tester.takeException(), isNull);
  }

  testWidgets('trainer dashboard does not overflow on a narrow phone', (
    tester,
  ) async {
    await pumpAt(
      tester,
      TrainerDashboardPage(
        trainees: [trainee],
        feedback: const [],
        onOpenTrainee: (_) {},
        onRefresh: () async {},
      ),
      const Size(320, 700),
    );
  });

  testWidgets('feedback filters wrap on a narrow phone', (tester) async {
    await pumpAt(
      tester,
      TrainerFeedbackPage(
        feedback: [feedback],
        onToggleRead: (_, _) async {},
        onAnswer: (_, _) async {},
        onDelete: (_) async {},
        onRefresh: () async {},
      ),
      const Size(320, 700),
    );
    final selectedChip = tester.widget<ChoiceChip>(
      find.byType(ChoiceChip).at(1),
    );
    expect(selectedChip.selected, isTrue);
  });

  testWidgets('payment content stays responsive on phone and tablet', (
    tester,
  ) async {
    for (final size in const [Size(320, 700), Size(1200, 900)]) {
      await pumpAt(
        tester,
        TrainerPaymentsPage(
          trainees: [trainee],
          onSave: (_, _, _, _) async {},
          onRefresh: () async {},
        ),
        size,
      );
      final content = tester.getSize(
        find.byKey(const ValueKey('trainer-responsive-content')),
      );
      expect(content.width, lessThanOrEqualTo(960));
    }
  });

  testWidgets('trainee calendar shows the first two weeks in day order', (
    tester,
  ) async {
    final days = [
      {
        'week': 2,
        'week_title': 'Scarico',
        'day_code': 'C',
        'title': 'Week 2 - Day C',
        'completion_feedback': [
          {'feeling': 4},
        ],
      },
      {'week': 1, 'day_code': 'C', 'title': 'Week 1 - Day C'},
      {'week': 2, 'day_code': 'A', 'title': 'Week 2 - Day A'},
      {'week': 3, 'day_code': 'A', 'title': 'Week 3 - Day A'},
      {
        'week': 1,
        'day_code': 'A',
        'title': 'Week 1 - Day A',
        'completed': true,
      },
      {'week': 2, 'day_code': 'B', 'title': 'Week 2 - Day B'},
      {'week': 1, 'day_code': 'B', 'title': 'Week 1 - Day B'},
    ];
    final repository = _FakeTrainerRepository(
      TrainerProgramData(
        plans: const [
          {
            'id': 'plan-new',
            'title': 'New plan',
            'status': 'active',
            'starts_on': '2026-10-10',
          },
          {
            'id': 'plan-old',
            'title': 'Old plan',
            'status': 'archived',
            'starts_on': '2026-09-10',
          },
        ],
        days: [
          ...days.map(
            (day) => {
              ...day,
              'completed': true,
              'workout_plan_days': {'plan_id': 'plan-new'},
            },
          ),
          {
            'week': 1,
            'day_code': 'A',
            'title': 'Old plan - Week 1 - Day A',
            'completed': true,
            'workout_plan_days': {'plan_id': 'plan-old'},
          },
        ],
        maxTests: const [],
        weightLogs: const [],
        heightLogs: const [],
        payments: const [],
        feedback: const [],
      ),
    );

    await pumpAt(
      tester,
      TrainerProgramPage(
        trainee: trainee,
        allTrainees: [trainee],
        repository: repository,
        onTraineeChanged: (_) {},
      ),
      const Size(800, 900),
    );
    await tester.pumpAndSettle();

    expect(find.text('Week 3 - Day A'), findsNothing);
    expect(find.text('Scarico'), findsOneWidget);
    expect(find.textContaining('Feeling: Good'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('trainer-plan-calendar-plan-new')),
        matching: find.text('Completed'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('trainer-plan-calendar-plan-old')),
        matching: find.text('Completed'),
      ),
      findsOneWidget,
    );
    final completedPlanTitle = find.text('Old plan');
    final completedPlanDate = find.text('10/09/2026');
    final completedPlanBadge = find.descendant(
      of: find.byKey(const ValueKey('trainer-plan-calendar-plan-old')),
      matching: find.text('Completed'),
    );
    final completedTitleAndDateCenter =
        (tester.getTopLeft(completedPlanTitle).dy +
            tester.getBottomLeft(completedPlanDate).dy) /
        2;
    expect(
      (tester.getCenter(completedPlanBadge).dy - completedTitleAndDateCenter)
          .abs(),
      lessThan(1),
    );
    final activePlanBadge = find.text('Active plan');
    final activePlanCompletedBadge = find.descendant(
      of: find.byKey(const ValueKey('trainer-plan-calendar-plan-new')),
      matching: find.text('Completed'),
    );
    expect(
      tester.getTopLeft(activePlanBadge).dy,
      lessThan(tester.getTopLeft(activePlanCompletedBadge).dy),
    );
    expect(
      tester.getTopRight(activePlanBadge).dx,
      closeTo(tester.getTopRight(activePlanCompletedBadge).dx, 1),
    );
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('trainer-plan-calendar-plan-old')),
        matching: find.text('Active plan'),
      ),
      findsNothing,
    );
    expect(
      find.byKey(const ValueKey('trainer-plan-calendar-plan-new')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('trainer-plan-calendar-plan-old')),
      findsOneWidget,
    );
    expect(
      tester
          .widget<Card>(
            find.byKey(const ValueKey('trainer-plan-calendar-plan-old')),
          )
          .color,
      AppTheme.theme.extension<AppColors>()!.successContainer,
    );
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('trainer-plan-calendar-plan-old')),
        matching: find.byIcon(Icons.check_circle),
      ),
      findsOneWidget,
    );
    final dayTitles = [
      'Week 1 - Day A',
      'Week 1 - Day B',
      'Week 1 - Day C',
      'Week 2 - Day A',
      'Week 2 - Day B',
      'Week 2 - Day C',
    ];
    final positions = dayTitles
        .map((title) => tester.getTopLeft(find.text(title)).dy)
        .toList();
    expect(positions, orderedEquals(positions.toList()..sort()));

    final completedDayTitle = find.text('Week 1 - Day A');
    final completedDayCard = tester.widget<Card>(
      find.ancestor(of: completedDayTitle, matching: find.byType(Card)).first,
    );
    expect(
      completedDayCard.color,
      AppTheme.theme.extension<AppColors>()!.successContainer,
    );
    expect(completedDayCard.elevation, 3);
    final completedDayTile = find
        .ancestor(of: completedDayTitle, matching: find.byType(ExpansionTile))
        .first;
    expect(
      tester
          .widget<Icon>(
            find.descendant(
              of: completedDayTile,
              matching: find.byIcon(Icons.calendar_today),
            ),
          )
          .color,
      AppTheme.theme.extension<AppColors>()!.success,
    );
    expect(
      find.descendant(
        of: completedDayTile,
        matching: find.byIcon(Icons.check_circle),
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Plan').first);
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('trainer-plan-calendar-plan-new')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('trainer-plan-calendar-plan-old')),
      findsOneWidget,
    );
    expect(
      tester
          .widget<Card>(
            find.byKey(const ValueKey('trainer-plan-calendar-plan-old')),
          )
          .color,
      AppTheme.theme.extension<AppColors>()!.successContainer,
    );
    expect(find.text('Old plan - Week 1 - Day A'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('trainer-plan-calendar-plan-new')),
        matching: find.text('Active plan'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('payment notes are submitted with the payment', (tester) async {
    String? savedNotes;
    await pumpAt(
      tester,
      TrainerPaymentsPage(
        trainees: [trainee],
        onSave: (_, _, _, notes) async => savedNotes = notes,
        onRefresh: () async {},
      ),
      const Size(500, 800),
    );

    await tester.enterText(find.byType(TextField).at(1), 'Paid in cash');
    await tester.tap(find.byIcon(Icons.save_outlined));
    await tester.pump();

    expect(savedNotes, 'Paid in cash');
  });

  testWidgets('invalid payment amounts are rejected and empty amounts clear', (
    tester,
  ) async {
    var saves = 0;
    double? savedAmount = 1;
    await pumpAt(
      tester,
      TrainerPaymentsPage(
        trainees: [trainee],
        onSave: (_, _, amount, _) async {
          saves++;
          savedAmount = amount;
        },
        onRefresh: () async {},
      ),
      const Size(500, 800),
    );
    for (final invalid in ['abc', '-1', 'NaN', 'Infinity']) {
      await tester.enterText(find.byType(TextField).first, invalid);
      await tester.tap(find.byIcon(Icons.save_outlined));
      await tester.pump();
      expect(saves, 0);
      expect(
        find.text('Enter a valid amount of zero or more.'),
        findsOneWidget,
      );
    }
    await tester.enterText(find.byType(TextField).first, '');
    await tester.tap(find.byIcon(Icons.save_outlined));
    await tester.pump();
    expect(saves, 1);
    expect(savedAmount, isNull);
  });

  testWidgets('trainer sees max tests in their dedicated tab', (tester) async {
    final repository = _FakeTrainerRepository(
      TrainerProgramData(
        plans: const [],
        days: const [],
        maxTests: const [
          {
            'id': 'max-test-1',
            'exercise': 'squat',
            'value': 140,
            'unit': 'kg',
            'recorded_at': '2026-09-30',
            'trainer_notes': 'Keep the same depth next time',
          },
          {
            'id': 'max-test-2',
            'exercise': 'deadlift',
            'value': 180,
            'unit': 'kg',
            'recorded_at': '2026-10-01',
          },
          {
            'id': 'max-test-3',
            'exercise': 'bench press',
            'value': 100,
            'unit': 'kg',
            'recorded_at': '2026-09-30',
          },
        ],
        weightLogs: const [],
        heightLogs: const [],
        payments: const [],
        feedback: const [],
      ),
    );

    await pumpAt(
      tester,
      TrainerProgramPage(
        trainee: trainee,
        allTrainees: [trainee],
        repository: repository,
        onTraineeChanged: (_) {},
      ),
      const Size(500, 800),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Keep the same depth next time'), findsNothing);

    await tester.tap(find.text('Max tests').first);
    await tester.pumpAndSettle();

    expect(
      find.textContaining('Keep the same depth next time'),
      findsOneWidget,
    );
    expect(find.text('01/10/2026'), findsOneWidget);
    expect(find.text('30/09/2026'), findsNWidgets(2));
    expect(find.byKey(const ValueKey('max-category-legs')), findsOneWidget);
    expect(find.text('Full history (1)'), findsNWidgets(3));
    expect(find.text('deadlift'), findsOneWidget);
    expect(find.text('bench press'), findsOneWidget);
  });

  testWidgets(
    'trainee card shows initials when no profile image is available',
    (tester) async {
      await pumpAt(
        tester,
        TrainerTraineeCard(
          trainee: TrainerTrainee(
            id: 'trainee-1',
            name: 'Alice',
            weight: 60,
            height: 170,
            paid: true,
            paymentAmount: 100,
            coachTip: '',
            trainerNotes: '',
            completedExercises: 1,
            totalExercises: 2,
          ),
          onOpen: () {},
        ),
        const Size(500, 700),
      );

      expect(find.text('A'), findsOneWidget);
    },
  );

  test('trainer trainee keeps profile image URL when provided', () {
    final trainee = TrainerTrainee(
      id: 'trainee-1',
      name: 'Alice',
      weight: 60,
      height: 170,
      paid: true,
      paymentAmount: 100,
      coachTip: '',
      trainerNotes: '',
      completedExercises: 1,
      totalExercises: 2,
      profileImageUrl: 'https://example.com/avatar.png',
    );

    expect(trainee.profileImageUrl, 'https://example.com/avatar.png');
  });
}

class _FakeTrainerRepository extends Fake implements TrainerRepository {
  _FakeTrainerRepository(this.program);

  final TrainerProgramData program;

  @override
  Future<TrainerProgramData> loadProgram(
    TrainerTrainee trainee,
    List<TrainerTrainee> allTrainees,
  ) async => program;
}
