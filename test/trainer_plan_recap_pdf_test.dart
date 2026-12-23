import 'dart:convert';

import 'package:calisync/trainer/pdf/trainer_plan_recap_pdf.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('splits week prescriptions from trainer notes', () {
    final notes = splitTrainerPlanExerciseNotes(
      'PDF exercise: Push-up\n\nGrip width: shoulder-width\n\n'
      'Sett 1: 3 x 8\n\nSett 2: 4 x 6\n\nRec/Som: 90 sec',
      weekLabel: 'Sett 2',
    );

    expect(notes.prescription, '4 x 6\nRec/Som: 90 sec');
    expect(notes.trainerNotes, 'Grip width: shoulder-width');

    final deloadNotes = splitTrainerPlanExerciseNotes(
      'PDF exercise: Push-up\n\nScarico: riposo',
      weekLabel: 'Scarico',
    );
    expect(deloadNotes.prescription, 'riposo');
    expect(deloadNotes.trainerNotes, isEmpty);
  });

  test('generates a multi-day recap with exercise notes and results', () async {
    final bytes = await buildTrainerPlanRecapPdf(
      title: 'Forza',
      traineeName: 'Atleta',
      startsOn: '2026-12-01',
      status: 'Attiva',
      notes: 'Progressione controllata',
      labels: const TrainerPlanRecapLabels(
        athlete: 'Allievo',
        startsOn: 'Inizio',
        status: 'Stato',
        planNotes: 'Note scheda',
        dayNotes: 'Note giorno',
        exercise: 'Nome esercizio',
        prescription: 'Cosa deve fare',
        traineeFeedback: 'Feedback allievo',
        trainerNotesColumn: 'Note trainer',
        duration: 'Durata',
        repetitions: 'Ripetizioni',
        traineeNotes: 'Note allievo',
        feedback: 'Feedback',
      ),
      days: const [
        TrainerPlanRecapDay(
          title: 'Settimana 1 · A',
          notes: 'Riscaldamento lungo',
          exercises: [
            TrainerPlanRecapExercise(
              name: 'Push-up',
              prescription: '4 x 8',
              duration: '20 min',
              repetitions: 30,
              trainerNotes: 'Controlla la discesa',
              traineeNotes: 'Spalla affaticata',
              feedback: 'Buon controllo',
            ),
          ],
        ),
        TrainerPlanRecapDay(
          title: 'Settimana 1 · B',
          exercises: [
            TrainerPlanRecapExercise(
              name: 'Pull-up',
              prescription: '3 x 5',
              repetitions: 0,
              trainerNotes: 'Usa elastico',
            ),
          ],
        ),
      ],
    );

    expect(utf8.decode(bytes.take(8).toList()), startsWith('%PDF-'));
    expect(bytes.length, greaterThan(1000));
  });
}
