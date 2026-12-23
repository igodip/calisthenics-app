// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get tutorialWelcomeTitle => 'Welcome to Calisync';

  @override
  String get tutorialWelcomeBody =>
      'Here’s a quick tour of your account. Open the menu at the top left to move between sections. You can skip this tour and replay it from Settings.';

  @override
  String get tutorialTrainerTrainees =>
      'Open My trainees from the menu to find your assigned athletes. Open an athlete’s program to review their plan and progress; final-week badges help you spot who needs their next plan.';

  @override
  String get tutorialTrainerPlans =>
      'Inside an athlete’s program, use the Plan tab to import a workout PDF and review the exercises. You can edit exercises, export a PDF recap with each day’s notes, and manage plans.';

  @override
  String get tutorialTrainerProgress =>
      'Use the Max tests tab or the trophy shortcut to compare results and histories. Add a new result or private trainer notes here; trainees can view their results but not those private notes.';

  @override
  String get tutorialTrainerPayments =>
      'Use Trainee payments to record payment status, amounts and notes. Current-month payment activates a trainee’s training features; profile and account controls stay available.';

  @override
  String get tutorialTraineePlan =>
      'Open Workout plan from the menu to follow your assigned days. During a session, record exercise completion, repetitions and your notes. Your trainer manages the program.';

  @override
  String get tutorialTraineeProgress =>
      'Open Max test tracking to see results recorded by your trainer. Filter by exercise category and period, then expand an exercise to review its attempt history.';

  @override
  String get tutorialTrainerFeedback =>
      'Open Trainee feedback to read updates, reply and mark messages as read. The menu badge helps you find unread feedback.';

  @override
  String get tutorialTraineeFeedback =>
      'Use My feedback to tell your trainer how training is going and read replies. You can also leave exercise-specific feedback during a session.';

  @override
  String get tutorialGuides =>
      'Use Guides for exercise instructions and reference pictures, and Terminology for training terms. Pictures open with pinch-to-zoom. Use Refresh if the catalog needs updating.';

  @override
  String get tutorialAccount =>
      'Open Profile, then Settings, to change your theme, read the privacy policy, replay this tutorial or delete your account. Language and logout are in Profile. These controls remain available while waiting for your trainer.';

  @override
  String get tutorialAdmin =>
      'The Admin console lets you manage trainer roles, account access and trainer assignments. Use it only for authorized account administration.';

  @override
  String get tutorialReplay => 'Replay account tutorial';

  @override
  String get tutorialFinish => 'Start using Calisync';

  @override
  String tutorialStep(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get timerLock => 'Lock timer view';

  @override
  String get timerUnlock => 'Unlock timer view';

  @override
  String get timerLocked => 'Timer locked';

  @override
  String get userIdTitle => 'User ID';

  @override
  String get userIdUnavailable => 'Not available';

  @override
  String get featureInDevelopment => 'Feature in development.';

  @override
  String get maxTestsResultsTitle => 'Results & history';

  @override
  String get maxTestsFilteredHistory => 'History in selected period';

  @override
  String get maxCategoryAll => 'All';

  @override
  String get maxCategoryPull => 'Pull';

  @override
  String get maxCategoryPush => 'Push';

  @override
  String get maxCategoryLegs => 'Legs';

  @override
  String get maxCategoryCore => 'Core';

  @override
  String get maxCategorySkills => 'Skills';

  @override
  String get maxCategoryOther => 'Other';

  @override
  String get maxUnitReps => 'reps';

  @override
  String get maxUnitSeconds => 's';

  @override
  String get maxUnitMinutes => 'min';

  @override
  String get maxTestsTraineeIntro =>
      'Review results recorded by your trainer, compare progress, and open the complete history for each exercise.';

  @override
  String get maxTestsTrainerIntro =>
      'Check progress by exercise, add results, and manage private trainer notes.';

  @override
  String get maxTestsSearch => 'Search exercises';

  @override
  String get maxTestsLatest => 'Latest result';

  @override
  String get maxTestsChange => 'Change';

  @override
  String get maxTestsHistory => 'Full history';

  @override
  String get maxTestsNoResults =>
      'No results yet. Your trainer can record your first tests.';

  @override
  String get maxTestsNoMatches =>
      'No results match these filters. Change the category, search, or period.';

  @override
  String get maxTestsLoadError =>
      'Could not load max tests. Check your connection and try again.';

  @override
  String get homeMascotAuraSwitch =>
      'Tap to change aura. Your choice is saved on this device.';

  @override
  String get homeMascotAuraDragonBall => 'Dragon Ball aura';

  @override
  String get homeMascotAuraNaruto => 'Naruto aura';

  @override
  String get trainerFinalWeekLabel => 'Final week';

  @override
  String get trainerFinalWeekTitle => 'Trainees in their final week';

  @override
  String get homeMascotTitle => 'Little athlete on Home';

  @override
  String get homeMascotDescription =>
      'Show a continuously exercising character on Home. Off by default. Saved on this device; respects reduced motion.';

  @override
  String exerciseGalleryOpen(String exercise) {
    return 'View pictures of $exercise';
  }

  @override
  String get exerciseGalleryView => 'View picture';

  @override
  String get exerciseGalleryReference =>
      'Reference illustration. Follow your trainer’s instructions.';

  @override
  String get exerciseGalleryUnavailable => 'Picture unavailable';

  @override
  String get exerciseGalleryZoomHint => 'Pinch to zoom';

  @override
  String exerciseGalleryPosition(int current, int total) {
    return '$current of $total';
  }

  @override
  String get trainerPaymentAmountInvalid =>
      'Enter a valid amount of zero or more.';

  @override
  String get copy => 'Copy';

  @override
  String get copied => 'Copied';

  @override
  String get privacyPolicyTitle => 'Privacy policy';

  @override
  String get registrationPrivacyNotice =>
      'Before creating an account, review how Calisync uses your data, including trainer and administrator access and notification previews.';

  @override
  String get privacySettingsDescription =>
      'Read how your account, training, photos and notifications are processed, and how to request deletion.';

  @override
  String get privacyPolicyOpenError =>
      'Could not open the privacy policy. Open this address in your browser:';

  @override
  String get waitingForTrainerTitle => 'Waiting for your trainer';

  @override
  String get waitingForTrainerDescription =>
      'Your training access has not been activated yet. Contact your trainer to arrange or confirm payment. You can still manage your profile and account, read feedback, and browse exercise guides.';

  @override
  String get trainingAccessChecking => 'Checking training access…';

  @override
  String get trainingAccessErrorTitle => 'Could not check training access';

  @override
  String get trainingAccessErrorDescription =>
      'Check your connection and try again. Your profile, settings and logout remain available.';

  @override
  String get trainingAccessRefresh => 'Check again';

  @override
  String get accountSettingsTitle => 'Settings';

  @override
  String get deleteAccountTitle => 'Delete account';

  @override
  String get deleteAccountConfirmation =>
      'Permanently delete your account, profile photos, trainee plans, feedback, progress and payment records? This cannot be undone. Other users’ accounts and workout history are preserved.';

  @override
  String get deleteAccountDescription =>
      'Permanently remove your account and associated data.';

  @override
  String get deleteAccountProgress => 'Deleting account…';

  @override
  String get deleteAccountError =>
      'Could not complete account deletion. Retry or contact dipaoloigor@gmail.com.';

  @override
  String get appTitle => 'Calisync';

  @override
  String get authErrorMessage => 'Authentication error';

  @override
  String get navHome => 'Home';

  @override
  String get navGuides => 'Guides';

  @override
  String get navProfile => 'Profile';

  @override
  String get navTerminology => 'Terminology';

  @override
  String get settingsThemeTitle => 'Theme';

  @override
  String get themeDefaultLabel => 'Default';

  @override
  String get themeBlackLabel => 'Black';

  @override
  String get themePinkLabel => 'Pink';

  @override
  String get themeRedLabel => 'Red';

  @override
  String get themeBlueLabel => 'Blue';

  @override
  String get themeYellowLabel => 'Yellow';

  @override
  String get themePurpleLabel => 'Purple';

  @override
  String get themeOrangeLabel => 'Orange';

  @override
  String get onboardingTitleOne => 'Build strength.\nMaster control.';

  @override
  String get onboardingDescriptionOne =>
      'Your calisthenics training, all in one place.';

  @override
  String get onboardingTitleTwo => 'See your\nprogress.';

  @override
  String get onboardingDescriptionTwo =>
      'Track reps, holds and every step forward.';

  @override
  String get onboardingTitleThree => 'Make training\na habit.';

  @override
  String get onboardingDescriptionThree =>
      'Your next session, ready when you are.';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingBack => 'Back';

  @override
  String get onboardingNext => 'Continue';

  @override
  String get guidesTitle => 'Skills';

  @override
  String get guidesSubtitle =>
      'Explore techniques, focus areas, and coaching tips for every skill.';

  @override
  String get guidesLoadError => 'Unable to load skill guides right now.';

  @override
  String get guidesPrimaryFocus => 'Primary focus';

  @override
  String get guidesCoachTip => 'Coach tip';

  @override
  String get difficultyBeginner => 'Beginner';

  @override
  String get difficultyIntermediate => 'Intermediate';

  @override
  String get difficultyAdvanced => 'Advanced';

  @override
  String get homeLoadErrorTitle => 'Unable to load workouts';

  @override
  String get retry => 'Retry';

  @override
  String get homeCoachTipTitle => 'Coach Tip';

  @override
  String get homeCoachTipPlaceholder =>
      'Your coach\'s latest tip will appear here.';

  @override
  String homeGreeting(String name) {
    return 'Hi, $name!';
  }

  @override
  String get homeMotivationalSentence1 => 'READY TO OUTDO YOURSELF?';

  @override
  String get homeMotivationalSentence2 => 'GET BETTER TODAY!';

  @override
  String get homeMotivationalSentence3 => 'READY TO GIVE IT YOUR ALL?';

  @override
  String get homeMotivationalSentence4 => 'THE BEST IS YET TO COME';

  @override
  String get homeMotivationalSentence5 => 'READY TO MAKE PROGRESS?';

  @override
  String get homeMotivationalSentence6 => 'YOUR NEXT CHALLENGE AWAITS';

  @override
  String get homeMotivationalSentence7 => 'YOU CAN DO MORE TODAY';

  @override
  String get homeMotivationalSentence8 => 'NEVER STOP IMPROVING';

  @override
  String get homeMotivationalSentence9 => 'BUILD YOUR BEST SELF';

  @override
  String get homeMotivationalSentence10 => 'ONE STEP FORWARD, EVERY DAY';

  @override
  String get homeViewStats => 'View Stats';

  @override
  String get homeProgressTitle => 'Monthly Progress';

  @override
  String get homeProgressWorkoutsLabel => 'Workouts';

  @override
  String get homeProgressTimeTrainedLabel => 'Time Trained';

  @override
  String homeProgressTimeValue(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get homeProgressNoPlan => 'No workout plan available yet.';

  @override
  String get homePlanStatsDaysLabel => 'Days';

  @override
  String get homePlanStatsExercisesLabel => 'Exercises';

  @override
  String get workoutPlanTitle => 'Workout plan';

  @override
  String get workoutPlanPdfView => 'View trainer PDF';

  @override
  String get workoutPlanPdfError =>
      'Could not load the workout plan PDF. Please try again.';

  @override
  String get traineeFeedbackTitle => 'My feedback';

  @override
  String get traineeFeedbackSubtitle =>
      'Tell your coach how you\'re feeling and how the plan is going.';

  @override
  String get traineeFeedbackQuestionLabel => 'How did your training feel?';

  @override
  String get traineeFeedbackQuestionHint =>
      'Share anything going well or that needs attention.';

  @override
  String get traineeFeedbackFeelingLabel => 'How are you feeling today?';

  @override
  String get traineeFeedbackFeelingHint =>
      'Pick one option before sending your feedback.';

  @override
  String get traineeFeedbackFeelingRequired =>
      'Choose how you feel before completing the workout.';

  @override
  String get traineeFeedbackFeelingVeryBad => 'Very bad';

  @override
  String get traineeFeedbackFeelingBad => 'Bad';

  @override
  String get traineeFeedbackFeelingOk => 'Ok';

  @override
  String get traineeFeedbackFeelingGood => 'Good';

  @override
  String get traineeFeedbackFeelingVeryGood => 'Very good';

  @override
  String get traineeFeedbackSubmit => 'Send feedback';

  @override
  String get traineeFeedbackSubmitted =>
      'Feedback saved. We\'ll share it with your coach.';

  @override
  String get traineeFeedbackLoadFailed => 'Unable to load feedback right now.';

  @override
  String get traineeFeedbackDelete => 'Delete feedback';

  @override
  String get traineeFeedbackDeleteTitle => 'Delete feedback?';

  @override
  String get traineeFeedbackDeleteMessage =>
      'Delete this feedback? This cannot be undone.';

  @override
  String get bugReportSettingsTitle => 'Report a problem';

  @override
  String get bugReportSettingsSubtitle => 'Found a bug? Help us fix it.';

  @override
  String get bugReportTitle => 'Bug report';

  @override
  String get bugReportTitleLabel => 'Title';

  @override
  String get bugReportTitleHint => 'Summarize the problem';

  @override
  String get bugReportDescriptionLabel => 'Description';

  @override
  String get bugReportDescriptionHint => 'Describe what happened';

  @override
  String get bugReportStepsLabel => 'Steps to reproduce (optional)';

  @override
  String get bugReportStepsHint => 'List the steps you took';

  @override
  String get bugReportExpectedResultLabel => 'Expected result (optional)';

  @override
  String get bugReportExpectedResultHint => 'What did you expect to happen?';

  @override
  String get bugReportActualResultLabel => 'Actual result (optional)';

  @override
  String get bugReportActualResultHint => 'What happened instead?';

  @override
  String get bugReportSubmit => 'Send report';

  @override
  String get bugReportSubmitted => 'Report sent. Thanks for helping us.';

  @override
  String bugReportSubmitError(String error) {
    return 'Could not send the report: $error';
  }

  @override
  String get bugReportRequired => 'This field is required.';

  @override
  String get adminBugReportsTitle => 'Bug reports';

  @override
  String get adminBugReportsSubtitle =>
      'Review and manage problems reported by users.';

  @override
  String get adminBugReportsSearch => 'Search reports';

  @override
  String get adminBugReportsEmpty => 'There are no reports.';

  @override
  String get adminBugReportsNoResults => 'No matching reports.';

  @override
  String adminBugReportsLoadError(String error) {
    return 'Could not load reports\n$error';
  }

  @override
  String get adminBugReportDetailTitle => 'Report details';

  @override
  String get adminBugReportReporter => 'Reporter ID';

  @override
  String get adminBugReportSubmittedAt => 'Date submitted';

  @override
  String get adminBugReportStatus => 'Status';

  @override
  String get adminBugReportStatusOpen => 'Open';

  @override
  String get adminBugReportStatusInProgress => 'In progress';

  @override
  String get adminBugReportStatusResolved => 'Resolved';

  @override
  String get adminBugReportDescription => 'Description';

  @override
  String get adminBugReportReproductionSteps => 'Steps to reproduce';

  @override
  String get adminBugReportExpectedBehavior => 'Expected result';

  @override
  String get adminBugReportActualBehavior => 'Actual result';

  @override
  String get adminBugReportPlatform => 'Platform';

  @override
  String get adminBugReportAppVersion => 'App version';

  @override
  String get adminBugReportUnavailable => 'Not provided';

  @override
  String get adminBugReportChangeStatus => 'Change status';

  @override
  String get adminBugReportStatusUpdated => 'Report status updated.';

  @override
  String adminBugReportUpdateFailed(String error) {
    return 'Could not update the report: $error';
  }

  @override
  String get adminBugReportDelete => 'Delete report';

  @override
  String get adminBugReportDeleteTitle => 'Delete this report?';

  @override
  String get adminBugReportDeleteMessage =>
      'This report will be permanently deleted. This action cannot be undone.';

  @override
  String get adminBugReportDeleted => 'Report deleted.';

  @override
  String adminBugReportDeleteFailed(String error) {
    return 'Could not delete the report: $error';
  }

  @override
  String get refresh => 'Refresh';

  @override
  String get homeEmptyTitle => 'No workouts available';

  @override
  String get homeEmptyDescription =>
      'Contact your coach to receive a new plan.';

  @override
  String get homePlanDefaultTitle => 'Workout plan';

  @override
  String get homePlanLatestLabel => 'Latest plan';

  @override
  String homePlanStartedLabel(String date) {
    return 'Started $date';
  }

  @override
  String get unauthenticated => 'User not authenticated';

  @override
  String get defaultExerciseName => 'Exercise';

  @override
  String get trainingHeaderExercise => 'Exercise';

  @override
  String get trainingHeaderExercises => 'Exercises';

  @override
  String get trainingHeaderSets => 'Sets';

  @override
  String get trainingHeaderReps => 'Repetitions';

  @override
  String get trainingTodayTitle => 'Today\'s Workout';

  @override
  String get trainingStartWorkout => 'Start Workout';

  @override
  String get trainingMarkAsCompleted => 'Mark as completed';

  @override
  String get trainingWorkoutCompleted => 'Workout Completed';

  @override
  String get trainingIncompleteTitle => 'Attention';

  @override
  String trainingIncompleteMessage(int count) {
    return 'Not all exercises have been completed ($count).';
  }

  @override
  String get trainingIncompleteOptionIgnore =>
      'Ignore unfinished exercises and mark as complete';

  @override
  String get trainingIncompleteOptionCompleteAll =>
      'Mark all exercises and workout as complete';

  @override
  String trainingDurationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get trainingCompletionSaved => 'Workout day updated';

  @override
  String trainingCompletionError(Object error) {
    return 'Unable to update workout: $error';
  }

  @override
  String get trainingCompletionUnavailable => 'Cannot update this workout day.';

  @override
  String get trainingExerciseCompletionSaved => 'Exercise updated';

  @override
  String trainingExerciseCompletionError(Object error) {
    return 'Unable to update exercise: $error';
  }

  @override
  String get trainingExerciseCompletionUnavailable =>
      'Cannot update this exercise.';

  @override
  String get trainingExerciseNotesTitle => 'Notes';

  @override
  String get trainingExerciseYourNotesLabel => 'Your notes';

  @override
  String get trainingExerciseSaveNotes => 'Save notes';

  @override
  String get trainingExerciseResolvedLabel => 'Mark as resolved';

  @override
  String get trainingExerciseNotesSaved => 'Notes updated';

  @override
  String trainingExerciseNotesError(Object error) {
    return 'Unable to update notes: $error';
  }

  @override
  String get trainingExerciseFeedbackTitle => 'Exercise feedback';

  @override
  String get trainingExerciseFeedbackHint =>
      'Add feedback for this completed exercise.';

  @override
  String get trainingExerciseFeedbackLabel => 'How did this exercise feel?';

  @override
  String get trainingExerciseSaveFeedback => 'Save feedback';

  @override
  String get trainingExerciseFeedbackSaved => 'Exercise feedback updated';

  @override
  String trainingExerciseFeedbackError(Object error) {
    return 'Unable to update exercise feedback: $error';
  }

  @override
  String get trainingExerciseRepsTitle => 'Completed repetitions';

  @override
  String get trainingExerciseRepsHint =>
      'Count the repetitions you completed, then save the result.';

  @override
  String get trainingExerciseRepsDecrease => 'Decrease repetitions';

  @override
  String get trainingExerciseRepsIncrease => 'Increase repetitions';

  @override
  String trainingExerciseRepsCount(int count) {
    return '$count completed repetitions';
  }

  @override
  String get trainingExerciseSaveReps => 'Save reps';

  @override
  String get trainingExerciseRepsSaved => 'Repetitions updated';

  @override
  String trainingExerciseRepsError(Object error) {
    return 'Unable to update repetitions: $error';
  }

  @override
  String logoutError(Object error) {
    return 'Error while logging out: $error';
  }

  @override
  String get profileFallbackName => 'User';

  @override
  String get userNotFound => 'User not found in the database';

  @override
  String get profileLoadError => 'Error loading data';

  @override
  String get profileNoData => 'No data available';

  @override
  String get profileEmailUnavailable => 'Email not available';

  @override
  String get profileStatusActive => 'Active account';

  @override
  String get profileStatusInactive => 'Inactive account';

  @override
  String get profilePlanActive => 'Active plan';

  @override
  String get profilePlanExpired => 'Plan expired';

  @override
  String get profileUsername => 'Username';

  @override
  String get profileNotSet => 'Not set';

  @override
  String get profileWeight => 'Weight';

  @override
  String profileWeightValue(String weight) {
    return '$weight kg';
  }

  @override
  String get profileHeight => 'Height';

  @override
  String profileHeightValue(String height) {
    return '$height cm';
  }

  @override
  String get profileMaxTestsTitle => 'Max test tracking';

  @override
  String get profileMaxTestsPeriodLabel => 'Period';

  @override
  String get profileMaxTestsPeriodMonth => 'Last 1 month';

  @override
  String get profileMaxTestsPeriodHalfYear => 'Last 6 months';

  @override
  String get profileMaxTestsPeriodYear => 'Last 1 year';

  @override
  String get profileMaxTestsPeriodAll => 'All time';

  @override
  String get profileMaxTestsBestPeriodLabel => 'Best in selected period';

  @override
  String get profileMaxTestsRefresh => 'Refresh';

  @override
  String profileMaxTestsHistoryDeltaLabel(String delta) {
    return 'Change $delta';
  }

  @override
  String get profileMaxTestsHistoryFirstEntry => 'First recorded attempt';

  @override
  String get profileMaxTestsBestLabel => 'Personal best';

  @override
  String get profileEdit => 'Edit profile';

  @override
  String get profileEditSubtitle => 'Update your personal details';

  @override
  String get profileSettingsSubtitle => 'Theme, privacy and account management';

  @override
  String get profileLanguageSettingsTitle => 'Language';

  @override
  String get profileLanguageSettingsSubtitle => 'Choose the app language';

  @override
  String get profileEditTitle => 'Edit profile';

  @override
  String get profileEditFullNameLabel => 'Full name';

  @override
  String get profileEditFullNameHint => 'How should we call you?';

  @override
  String get profileEditWeightLabel => 'Weight';

  @override
  String get profileEditWeightHint => 'Enter your weight in kg (optional)';

  @override
  String get profileEditWeightInvalid => 'Enter a valid positive weight.';

  @override
  String get profileEditHeightLabel => 'Height';

  @override
  String get profileEditHeightHint => 'Enter your height in cm (optional)';

  @override
  String get profileEditHeightInvalid => 'Enter a valid positive height.';

  @override
  String get profilePhotoEdit => 'Change photo';

  @override
  String get profileEditCancel => 'Cancel';

  @override
  String get profileEditSave => 'Save changes';

  @override
  String get profileEditSuccess => 'Profile updated successfully';

  @override
  String profileEditError(Object error) {
    return 'Unable to update profile: $error';
  }

  @override
  String get logout => 'Log out';

  @override
  String get languageSystemLabel => 'System default';

  @override
  String get languageEnglishLabel => 'English';

  @override
  String get languageItalianLabel => 'Italian';

  @override
  String get languageSpanishLabel => 'Spanish';

  @override
  String redirectError(Object error) {
    return 'Error during redirect: $error';
  }

  @override
  String linkError(Object error) {
    return 'Link error: $error';
  }

  @override
  String get missingFieldsError => 'Please fill out all required fields.';

  @override
  String get passwordMismatch => 'Passwords do not match.';

  @override
  String get invalidCredentials => 'The email or password is incorrect.';

  @override
  String get emailNotConfirmed =>
      'Confirm your email address before signing in.';

  @override
  String get emailAlreadyRegistered =>
      'An account with this email address already exists.';

  @override
  String get weakPassword =>
      'The password does not meet the security requirements.';

  @override
  String get invalidEmail => 'Enter a valid email address.';

  @override
  String get signupDisabled => 'Sign-up is not available right now.';

  @override
  String get authTooManyRequests =>
      'Too many requests. Please try again later.';

  @override
  String get authServiceUnavailable =>
      'The service is temporarily unavailable. Please try again later.';

  @override
  String get authOperationFailed =>
      'The operation could not be completed. Please try again.';

  @override
  String get signupEmailCheck =>
      'Sign-up complete! Check your email to confirm your account.';

  @override
  String unexpectedError(Object error) {
    return 'Unexpected error: $error';
  }

  @override
  String get loginGreeting => 'Ready for your next session?';

  @override
  String get signupGreeting => 'Create your account to get started.';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get loginButton => 'Sign in';

  @override
  String get signupButton => 'Create account';

  @override
  String get noAccountPrompt => 'Don\'t have an account? Sign up';

  @override
  String get existingAccountPrompt => 'Already have an account? Sign in';

  @override
  String get forgotPasswordLink => 'Forgot your password?';

  @override
  String passwordResetEmailSent(String email) {
    return 'Password reset link sent to $email. Check your inbox.';
  }

  @override
  String get passwordResetEmailMissing =>
      'Enter your email to receive a reset link.';

  @override
  String get passwordResetDialogTitle => 'Choose a new password';

  @override
  String get passwordResetDialogDescription =>
      'Enter a new password to secure your account.';

  @override
  String get passwordResetNewPasswordLabel => 'New password';

  @override
  String get passwordResetConfirmPasswordLabel => 'Confirm new password';

  @override
  String get passwordResetMismatch => 'Passwords do not match.';

  @override
  String get passwordResetSuccess =>
      'Password updated successfully. You can continue using the app.';

  @override
  String get passwordResetSubmit => 'Update password';

  @override
  String get cancel => 'Cancel';

  @override
  String get add => 'Add';

  @override
  String get start => 'Start';

  @override
  String get timerTitle => 'Timer';

  @override
  String get timerModeAmrap => 'AMRAP';

  @override
  String get timerModeEmom => 'EMOM';

  @override
  String get timerModeForTime => 'FOR TIME';

  @override
  String get timerModeTabata => 'TABATA';

  @override
  String get timerWorkoutDuration => 'Duration (min)';

  @override
  String get timerWorkoutUnlimited => 'As long as possible';

  @override
  String get timerWorkoutElapsed => 'Elapsed';

  @override
  String timerWorkoutMinute(int minute) {
    return 'Minute $minute';
  }

  @override
  String get timerTabataWork => 'Work';

  @override
  String get timerTabataRest => 'Rest';

  @override
  String get timerWorkoutFinish => 'Finish';

  @override
  String get timerWorkoutComplete => 'COMPLETE';

  @override
  String get timerPhasePrepare => 'GET READY';

  @override
  String get timerAmrapReps => 'Reps';

  @override
  String get timerAmrapAddRep => 'Add rep';

  @override
  String get timerChangeModeTitle => 'Change timer?';

  @override
  String get timerChangeModeWarning =>
      'If you change timers, you will lose the progress on the current timer.';

  @override
  String get timerChangeModeConfirm => 'Change timer';

  @override
  String get timerPhaseWork => 'WORK';

  @override
  String get timerPhaseRest => 'REST';

  @override
  String get timerRoundsLabel => 'Rounds';

  @override
  String get timerControlPause => 'PAUSE';

  @override
  String get timerControlPlay => 'PLAY';

  @override
  String get timerControlReset => 'RESET';

  @override
  String weekNumber(int week) {
    return 'Week $week';
  }

  @override
  String get defaultWorkoutTitle => 'Workout';

  @override
  String get terminologyTitle => 'Terminology';

  @override
  String get traineeFeedbackAnsweredTitle => 'Your feedback';

  @override
  String get traineeFeedbackAnsweredEmpty => 'No feedback yet.';

  @override
  String get traineeFeedbackPendingChip => 'Waiting for trainer';

  @override
  String get traineeFeedbackAnsweredChip => 'Answered';

  @override
  String get traineeFeedbackSentAt => 'Sent:';

  @override
  String get traineeFeedbackAnsweredAt => 'Answered:';

  @override
  String get traineeFeedbackTrainerAnswer => 'Trainer answer';

  @override
  String get traineeFeedbackLastAnsweredTitle => 'Latest trainer answer';

  @override
  String get traineeFeedbackYourMessage => 'Your message';

  @override
  String get traineeFeedbackAnsweredAtHome => 'Answered on';

  @override
  String get trainerMenuGroup => 'TRAINER';

  @override
  String get trainerNavDashboard => 'Trainer dashboard';

  @override
  String get trainerNavTrainees => 'My trainees';

  @override
  String get trainerNavFeedback => 'Trainee feedback';

  @override
  String get trainerNavPayments => 'Trainee payments';

  @override
  String get trainerWorkspaceTitle => 'Trainer workspace';

  @override
  String get trainerWorkspaceSubtitle =>
      'Your assigned athletes and their latest activity.';

  @override
  String get trainerAssignedTrainees => 'Assigned trainees';

  @override
  String get trainerUnreadFeedback => 'Unread feedback';

  @override
  String trainerWorkoutFeeling(String feeling) {
    return 'Feeling: $feeling';
  }

  @override
  String get trainerActivePlans => 'Active plans';

  @override
  String get trainerOverdue => 'Overdue';

  @override
  String get trainerTraineesTitle => 'Trainees';

  @override
  String get trainerNoAssignedTrainees =>
      'No trainees are assigned to you yet.';

  @override
  String get trainerStatusActive => 'Active';

  @override
  String get trainerPlanProgress => 'Plan progress';

  @override
  String get trainerOpenProgram => 'Open program';

  @override
  String get trainerSearchTrainees => 'Search trainees';

  @override
  String trainerAssignedCount(int count) {
    return '$count assigned trainees';
  }

  @override
  String get trainerNoMatchingTrainees => 'No matching trainees.';

  @override
  String get trainerFilterAll => 'All';

  @override
  String get trainerFilterUnread => 'Unread';

  @override
  String get trainerFilterAnswered => 'Answered';

  @override
  String get trainerNoFeedbackInView => 'No feedback in this view.';

  @override
  String get trainerStatusRead => 'Read';

  @override
  String get trainerStatusUnread => 'Unread';

  @override
  String get trainerYourAnswer => 'Your answer';

  @override
  String get trainerReplyHint => 'Reply to trainee';

  @override
  String get trainerSendAnswer => 'Send answer';

  @override
  String get trainerMarkUnread => 'Mark unread';

  @override
  String get trainerMarkRead => 'Mark read';

  @override
  String get trainerFeedbackMarkedRead =>
      'Marked as read. You can still find it under All.';

  @override
  String get trainerFeedbackMarkedUnread => 'Marked as unread.';

  @override
  String get trainerAnswerRequired => 'Write an answer first.';

  @override
  String get trainerPaid => 'Paid';

  @override
  String get trainerReceived => 'Received';

  @override
  String get trainerMonthlyAmount => 'Monthly amount';

  @override
  String get trainerPaymentNotes => 'Payment notes';

  @override
  String get trainerAppAccessActive => 'App access active';

  @override
  String trainerLoadToolsError(String error) {
    return 'Unable to load trainer tools\n$error';
  }

  @override
  String get trainerRetry => 'Retry';

  @override
  String get trainerOverviewTab => 'Overview';

  @override
  String get trainerPlanTab => 'Plan';

  @override
  String get trainerHistoryTab => 'History';

  @override
  String trainerLoadProgramError(String error) {
    return 'Unable to load program\n$error';
  }

  @override
  String get trainerAthleteData => 'Athlete data';

  @override
  String get trainerNameLabel => 'Name';

  @override
  String get trainerWeightLabel => 'Weight';

  @override
  String get trainerPaymentLabel => 'Payment';

  @override
  String get trainerOnTime => 'On time';

  @override
  String get trainerProgressLabel => 'Progress';

  @override
  String get trainerCoachTip => 'Coach tip';

  @override
  String get trainerCoachTipHint => 'Visible to the trainee in the app';

  @override
  String get trainerPrivateNotes => 'Private trainer notes';

  @override
  String get trainerSave => 'Save';

  @override
  String get trainerCoachFieldsSaved => 'Coach tip and private notes saved.';

  @override
  String get trainerTrainingCalendar => 'Training calendar';

  @override
  String get trainerNoScheduledDays => 'No scheduled days.';

  @override
  String trainerShowMoreDays(int count) {
    return 'Show $count more days';
  }

  @override
  String get trainerShowLessDays => 'Show fewer days';

  @override
  String get trainerFeedbackTitle => 'Feedback';

  @override
  String get trainerNoFeedbackYet => 'No feedback yet.';

  @override
  String get trainerCreateWorkoutPlan => 'Create workout plan';

  @override
  String get trainerImportPdf => 'Import PDF';

  @override
  String get trainerImportingPdf => 'Reading PDF…';

  @override
  String get trainerPdfPreviewTitle => 'Review imported plan';

  @override
  String get trainerPdfPlanName => 'Plan name';

  @override
  String trainerPdfSummary(int days, int exercises) {
    return '$days days and $exercises exercises detected';
  }

  @override
  String trainerPdfDaySummary(String week, String day, int exercises) {
    return 'Week $week · Day $day: $exercises exercises';
  }

  @override
  String get trainerPdfConfirmImport => 'Import plan';

  @override
  String get trainerPdfImportSuccess => 'Workout plan imported successfully.';

  @override
  String get trainerPdfImportFailed =>
      'The PDF could not be imported. Make sure it contains GIORNO A–G workout tables.';

  @override
  String get trainerPdfFileUnavailable =>
      'The PDF is invalid or larger than 25 MB. Select another file.';

  @override
  String get trainerNoPlans => 'No plans created.';

  @override
  String get trainerWorkoutPlanFallback => 'Workout plan';

  @override
  String get trainerExportPlanRecap => 'Export recap';

  @override
  String get trainerPlanRecapExported => 'Recap PDF saved.';

  @override
  String trainerPlanRecapExportFailed(String error) {
    return 'Could not export recap: $error';
  }

  @override
  String get trainerPlanRecapAthlete => 'Trainee';

  @override
  String get trainerPlanRecapStartsOn => 'Start date';

  @override
  String get trainerPlanRecapStatus => 'Status';

  @override
  String get trainerPlanRecapNotes => 'Plan notes';

  @override
  String get trainerPlanRecapDayNotes => 'Day notes';

  @override
  String get trainerPlanRecapPrescription => 'What to do';

  @override
  String get trainerPlanRecapRepetitions => 'Repetitions';

  @override
  String get trainerPlanRecapCompleted => 'Completed';

  @override
  String get trainerPlanRecapNotCompleted => 'Not completed';

  @override
  String get trainerPlanRecapTraineeNotes => 'Trainee notes';

  @override
  String get trainerPlanRecapFeedback => 'Trainee feedback';

  @override
  String get trainerMaxTests => 'Max tests';

  @override
  String get trainerNoMaxTests => 'No max tests.';

  @override
  String get trainerAddMaxTest => 'Add max test';

  @override
  String get trainerMaxTestExercise => 'Exercise';

  @override
  String get trainerMaxTestExerciseRequired => 'Select an exercise.';

  @override
  String get trainerMaxTestOther => 'Other';

  @override
  String get trainerMaxTestCustomExerciseName => 'Custom exercise name';

  @override
  String get trainerMaxTestValue => 'Result';

  @override
  String get trainerMaxTestValueInvalid => 'Enter a value greater than zero.';

  @override
  String get trainerMaxTestUnit => 'Unit';

  @override
  String get trainerMaxTestDate => 'Test date';

  @override
  String get trainerMaxTestSaved => 'Max test saved.';

  @override
  String get trainerMaxTestPrivateNotesHint =>
      'Visible only to assigned trainers';

  @override
  String get trainerEditMaxTestNotes => 'Edit private notes';

  @override
  String get trainerMaxTestNotesUpdated => 'Max test notes updated.';

  @override
  String trainerMaxTestSaveError(String error) {
    return 'Unable to save max test: $error';
  }

  @override
  String get trainerDeleteMaxTest => 'Delete max test';

  @override
  String get trainerDeleteMaxTestTitle => 'Delete max test?';

  @override
  String get trainerDeleteMaxTestMessage =>
      'This result will be permanently removed.';

  @override
  String get trainerMaxTestDeleted => 'Max test deleted.';

  @override
  String trainerMaxTestDeleteError(String error) {
    return 'Unable to delete max test: $error';
  }

  @override
  String get trainerWeightHistory => 'Weight history';

  @override
  String get trainerNoWeightEntries => 'No weight entries.';

  @override
  String get trainerHeightHistory => 'Height entries';

  @override
  String get trainerNoHeightEntries => 'No height entries.';

  @override
  String get trainerPaymentHistory => 'Payment history';

  @override
  String get trainerNoPayments => 'No payments.';

  @override
  String get trainerTrainingDayFallback => 'Training day';

  @override
  String trainerExercisesCompleted(int completed, int total) {
    return '$completed/$total exercises completed';
  }

  @override
  String get trainerPlanCompleted => 'Completed';

  @override
  String get trainerExerciseFallback => 'Exercise';

  @override
  String get trainerEditExerciseTitle => 'Edit exercise';

  @override
  String get trainerExerciseName => 'Exercise name';

  @override
  String get trainerExerciseDuration => 'Duration';

  @override
  String get trainerExerciseNotes => 'Trainer notes';

  @override
  String get trainerExerciseUpdated => 'Exercise updated successfully.';

  @override
  String get trainerExerciseNameRequired => 'Enter an exercise name.';

  @override
  String get trainerExerciseDurationInvalid =>
      'Enter a valid duration in minutes.';

  @override
  String trainerMinutesDuration(String minutes) {
    return '$minutes min';
  }

  @override
  String trainerExerciseResult(String minutes, String reps) {
    return '$minutes min · $reps reps';
  }

  @override
  String trainerTraineeNote(String notes) {
    return 'Trainee: $notes';
  }

  @override
  String trainerTraineeExerciseFeedback(String comment) {
    return 'Exercise comment: $comment';
  }

  @override
  String get trainerDeletePlanTitle => 'Delete plan?';

  @override
  String trainerDeletePlanMessage(String title) {
    return 'Delete “$title”?';
  }

  @override
  String get trainerCancel => 'Cancel';

  @override
  String get trainerDelete => 'Delete';

  @override
  String get trainerDeleteFeedback => 'Delete feedback';

  @override
  String get trainerDeleteFeedbackTitle => 'Delete feedback?';

  @override
  String trainerDeleteFeedbackMessage(String name) {
    return 'Delete this feedback from $name? This cannot be undone.';
  }

  @override
  String get trainerNewPlan => 'New workout plan';

  @override
  String get trainerPlanName => 'Plan name';

  @override
  String get trainerNotes => 'Notes';

  @override
  String get trainerCreate => 'Create';

  @override
  String get adminMenuGroup => 'ADMIN';

  @override
  String get adminNavConsole => 'Admin console';

  @override
  String get adminOverview => 'Overview';

  @override
  String get adminUsers => 'Users';

  @override
  String get adminAssignments => 'Assignments';

  @override
  String get adminTotalUsers => 'Total users';

  @override
  String get adminTrainees => 'Trainees';

  @override
  String get adminTrainers => 'Trainers';

  @override
  String get adminSuspended => 'Suspended';

  @override
  String get adminNoUsers => 'No matching users.';

  @override
  String get adminNoAssignments => 'No trainer assignments yet.';

  @override
  String get adminSearchAssignments => 'Search assignments';

  @override
  String get adminSearchUsers => 'Search users';

  @override
  String get adminRoleAdmin => 'Admin';

  @override
  String get adminRoleTrainer => 'Trainer';

  @override
  String get adminRoleTrainee => 'Trainee';

  @override
  String get adminAccessActive => 'Access active';

  @override
  String get adminAccessSuspended => 'Access suspended';

  @override
  String get adminCurrentAccount => 'Your account';

  @override
  String get adminGrantTrainer => 'Grant trainer role';

  @override
  String get adminRevokeTrainer => 'Revoke trainer role';

  @override
  String get adminSuspend => 'Suspend access';

  @override
  String get adminRestoreAccess => 'Restore access';

  @override
  String get adminConfirmSuspendTitle => 'Suspend account?';

  @override
  String adminConfirmSuspendMessage(String name) {
    return 'Suspend app access for $name?';
  }

  @override
  String get adminConfirmRevokeTitle => 'Revoke trainer role?';

  @override
  String adminConfirmRevokeMessage(String name) {
    return 'Revoke trainer access for $name? Their assignments will be removed.';
  }

  @override
  String get adminCancel => 'Cancel';

  @override
  String get adminConfirm => 'Confirm';

  @override
  String get adminAssignmentTrainer => 'Trainer';

  @override
  String get adminAssignmentTrainee => 'Trainee';

  @override
  String get adminAddAssignment => 'Add assignment';

  @override
  String get adminRemoveAssignment => 'Remove assignment';

  @override
  String adminLoadError(String error) {
    return 'Unable to load admin tools\n$error';
  }

  @override
  String adminActionFailed(String error) {
    return 'Admin action failed: $error';
  }

  @override
  String get authWelcomeTitle => 'Welcome back.';

  @override
  String get authShowPassword => 'Show password';

  @override
  String get authHidePassword => 'Hide password';
}
