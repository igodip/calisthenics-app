import '../l10n/app_localizations.dart';

String? localizedFeedbackFeeling(AppLocalizations l10n, int? feeling) {
  return switch (feeling) {
    1 => l10n.traineeFeedbackFeelingVeryBad,
    2 => l10n.traineeFeedbackFeelingBad,
    3 => l10n.traineeFeedbackFeelingOk,
    4 => l10n.traineeFeedbackFeelingGood,
    5 => l10n.traineeFeedbackFeelingVeryGood,
    _ => null,
  };
}
