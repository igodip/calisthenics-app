import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class TrainerPlanRecapExercise {
  const TrainerPlanRecapExercise({
    required this.name,
    required this.prescription,
    this.duration,
    this.repetitions,
    this.trainerNotes,
    this.traineeNotes,
    this.feedback,
  });

  final String name;
  final String? prescription;
  final String? duration;
  final int? repetitions;
  final String? trainerNotes;
  final String? traineeNotes;
  final String? feedback;
}

class TrainerPlanRecapDay {
  const TrainerPlanRecapDay({
    required this.title,
    required this.exercises,
    this.notes,
  });

  final String title;
  final String? notes;
  final List<TrainerPlanRecapExercise> exercises;
}

class TrainerPlanRecapLabels {
  const TrainerPlanRecapLabels({
    required this.athlete,
    required this.startsOn,
    required this.status,
    required this.planNotes,
    required this.dayNotes,
    required this.exercise,
    required this.prescription,
    required this.traineeFeedback,
    required this.trainerNotesColumn,
    required this.duration,
    required this.repetitions,
    required this.traineeNotes,
    required this.feedback,
  });

  final String athlete;
  final String startsOn;
  final String status;
  final String planNotes;
  final String dayNotes;
  final String exercise;
  final String prescription;
  final String traineeFeedback;
  final String trainerNotesColumn;
  final String duration;
  final String repetitions;
  final String traineeNotes;
  final String feedback;
}

class TrainerPlanExerciseNotes {
  const TrainerPlanExerciseNotes({
    required this.prescription,
    required this.trainerNotes,
  });

  final String prescription;
  final String trainerNotes;
}

TrainerPlanExerciseNotes splitTrainerPlanExerciseNotes(
  String? notes, {
  required String weekLabel,
}) {
  final prescription = <String>[];
  final trainerNotes = <String>[];
  final weekKey = _weekKey(weekLabel);
  final paragraphs = (notes ?? '')
      .replaceAll('\r\n', '\n')
      .split(RegExp(r'\n\s*\n'));

  for (final paragraph in paragraphs) {
    final value = paragraph.trim();
    if (value.isEmpty ||
        RegExp(r'^PDF exercise\s*:', caseSensitive: false).hasMatch(value)) {
      continue;
    }

    final weekEntry = RegExp(
      r'^(Sett\s*\d+|Scarico)\s*:\s*([\s\S]*)$',
      caseSensitive: false,
    ).firstMatch(value);
    if (weekEntry != null) {
      if (_weekKey(weekEntry.group(1)!) == weekKey) {
        final action = weekEntry.group(2)!.trim();
        if (action.isNotEmpty) prescription.add(action);
      }
      continue;
    }

    if (RegExp(r'^Rec/Som\s*:', caseSensitive: false).hasMatch(value)) {
      prescription.add(value);
    } else {
      trainerNotes.add(value);
    }
  }

  return TrainerPlanExerciseNotes(
    prescription: prescription.join('\n'),
    trainerNotes: trainerNotes.join('\n\n'),
  );
}

String _weekKey(String value) {
  if (RegExp(r'scarico|deload', caseSensitive: false).hasMatch(value)) {
    return 'scarico';
  }
  final match = RegExp(
    r'(?:sett(?:imana)?|week)\s*(\d+)',
    caseSensitive: false,
  ).firstMatch(value);
  return match == null ? value.trim().toLowerCase() : 'week:${match.group(1)}';
}

Future<Uint8List> buildTrainerPlanRecapPdf({
  required String title,
  required String traineeName,
  required String? startsOn,
  required String? status,
  required String? notes,
  required TrainerPlanRecapLabels labels,
  required List<TrainerPlanRecapDay> days,
}) async {
  final regularFont = pw.Font.ttf(
    await rootBundle.load('assets/fonts/roboto-regular.ttf'),
  );
  final boldFont = pw.Font.ttf(
    await rootBundle.load('assets/fonts/roboto-bold.ttf'),
  );
  final document = pw.Document(
    theme: pw.ThemeData.withFont(base: regularFont, bold: boldFont),
  );
  final labelStyle = pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold);
  const bodyStyle = pw.TextStyle(fontSize: 9);

  pw.Widget cell(String value, {bool bold = false}) => pw.Padding(
    padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 5),
    child: pw.Text(value, style: bold ? labelStyle : bodyStyle),
  );

  final tables = <pw.Widget>[];
  for (var dayIndex = 0; dayIndex < days.length; dayIndex++) {
    final day = days[dayIndex];
    final rows = <pw.TableRow>[
      pw.TableRow(
        repeat: true,
        decoration: const pw.BoxDecoration(color: PdfColors.grey200),
        children: [
          cell(labels.exercise, bold: true),
          cell(labels.prescription, bold: true),
          cell(labels.traineeFeedback, bold: true),
          cell(labels.trainerNotesColumn, bold: true),
        ],
      ),
      pw.TableRow(
        decoration: const pw.BoxDecoration(color: PdfColors.blueGrey100),
        children: [
          cell(dayIndex == 0 ? '$title\n${day.title}' : day.title, bold: true),
          cell(
            dayIndex == 0
                ? [
                    '${labels.athlete}: $traineeName',
                    if (startsOn != null && startsOn.isNotEmpty)
                      '${labels.startsOn}: $startsOn',
                    if (status != null && status.isNotEmpty)
                      '${labels.status}: $status',
                  ].join('\n')
                : '',
          ),
          cell(''),
          cell(
            [
              if (dayIndex == 0 && notes != null && notes.isNotEmpty)
                '${labels.planNotes}: $notes',
              if (day.notes != null && day.notes!.isNotEmpty)
                '${labels.dayNotes}: ${day.notes}',
            ].join('\n'),
          ),
        ],
      ),
    ];

    for (final exercise in day.exercises) {
      final prescription = <String>[
        if (exercise.prescription case final value? when value.isNotEmpty)
          value,
        if (exercise.duration case final duration?)
          '${labels.duration}: $duration',
        if (exercise.repetitions case final repetitions? when repetitions > 0)
          '$repetitions ${labels.repetitions.toLowerCase()}',
      ];
      final feedback = <String>[
        if (exercise.traineeNotes case final value?)
          '${labels.traineeNotes}: $value',
        if (exercise.feedback case final value?) '${labels.feedback}: $value',
      ];
      rows.add(
        pw.TableRow(
          children: [
            cell(exercise.name),
            cell(prescription.join('\n')),
            cell(feedback.join('\n')),
            cell(exercise.trainerNotes ?? ''),
          ],
        ),
      );
    }

    tables.add(
      pw.Table(
        border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
        columnWidths: const {
          0: pw.FlexColumnWidth(2),
          1: pw.FlexColumnWidth(3),
          2: pw.FlexColumnWidth(2.5),
          3: pw.FlexColumnWidth(2.5),
        },
        children: rows,
      ),
    );
    if (dayIndex < days.length - 1) {
      tables.add(pw.SizedBox(height: 10));
    }
  }

  document.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(32),
      build: (context) => tables,
    ),
  );

  return document.save();
}
