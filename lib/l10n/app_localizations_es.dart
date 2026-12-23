// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get tutorialWelcomeTitle => 'Bienvenido a Calisync';

  @override
  String get tutorialWelcomeBody =>
      'Esta es una breve guía de tu cuenta. Abre el menú de arriba a la izquierda para cambiar de sección. Puedes omitir la guía y repetirla desde Ajustes.';

  @override
  String get tutorialTrainerTrainees =>
      'Abre Mis alumnos desde el menú para encontrar a tus atletas asignados. Abre el programa de un atleta para revisar su plan y progreso; las etiquetas de última semana indican quién puede necesitar su próximo plan.';

  @override
  String get tutorialTrainerPlans =>
      'Dentro del programa de un atleta, usa la pestaña Plan para importar un PDF de entrenamiento y revisar los ejercicios. Puedes editar ejercicios, exportar un resumen PDF con las notas de cada día y gestionar los planes.';

  @override
  String get tutorialTrainerProgress =>
      'Usa la pestaña Pruebas máximas o el acceso con el trofeo para comparar resultados e historiales. Añade un resultado o notas privadas del entrenador; los alumnos ven sus resultados, pero no esas notas.';

  @override
  String get tutorialTrainerPayments =>
      'Usa Pagos de alumnos para registrar pagos, importes y notas. El pago del mes actual activa las funciones de entrenamiento; el perfil y los controles de la cuenta siguen disponibles.';

  @override
  String get tutorialTraineePlan =>
      'Abre Plan de entrenamiento desde el menú para seguir tus días asignados. Durante una sesión, registra ejercicios completados, repeticiones y notas. Tu entrenador gestiona el programa.';

  @override
  String get tutorialTraineeProgress =>
      'Abre Seguimiento de pruebas máximas para ver los resultados registrados por tu entrenador. Filtra por categoría y período, y despliega un ejercicio para revisar su historial de intentos.';

  @override
  String get tutorialTrainerFeedback =>
      'Abre Comentarios de los alumnos para leer actualizaciones, responder y marcar mensajes como leídos. El contador del menú te ayuda a encontrar comentarios sin leer.';

  @override
  String get tutorialTraineeFeedback =>
      'Usa Mis comentarios para contar a tu entrenador cómo va el entrenamiento y leer sus respuestas. También puedes dejar comentarios sobre ejercicios concretos durante una sesión.';

  @override
  String get tutorialGuides =>
      'Usa Guías para consultar instrucciones e imágenes de ejercicios, y Terminología para los términos de entrenamiento. Abre las imágenes y pellizca para ampliar. Usa Actualizar para recargar el catálogo.';

  @override
  String get tutorialAccount =>
      'Abre Perfil y luego Ajustes para cambiar el tema, leer la política de privacidad, repetir esta guía o eliminar tu cuenta. El idioma y cerrar sesión están en Perfil. Estos controles siguen disponibles mientras esperas a tu entrenador.';

  @override
  String get tutorialAdmin =>
      'La Consola de administración permite gestionar roles de entrenador, acceso a las cuentas y asignaciones de alumnos. Úsala solo para tareas de administración autorizadas.';

  @override
  String get tutorialReplay => 'Repetir la guía de la cuenta';

  @override
  String get tutorialFinish => 'Empezar a usar Calisync';

  @override
  String tutorialStep(int current, int total) {
    return 'Paso $current de $total';
  }

  @override
  String get timerLock => 'Bloquear vista del temporizador';

  @override
  String get timerUnlock => 'Desbloquear vista del temporizador';

  @override
  String get timerLocked => 'Temporizador bloqueado';

  @override
  String get userIdTitle => 'ID de usuario';

  @override
  String get userIdUnavailable => 'No disponible';

  @override
  String get featureInDevelopment => 'Función en desarrollo.';

  @override
  String get maxTestsResultsTitle => 'Resultados e historial';

  @override
  String get maxTestsFilteredHistory => 'Historial del período seleccionado';

  @override
  String get maxCategoryAll => 'Todos';

  @override
  String get maxCategoryPull => 'Tracción';

  @override
  String get maxCategoryPush => 'Empuje';

  @override
  String get maxCategoryLegs => 'Piernas';

  @override
  String get maxCategoryCore => 'Core';

  @override
  String get maxCategorySkills => 'Habilidades';

  @override
  String get maxCategoryOther => 'Otros';

  @override
  String get maxUnitReps => 'rep.';

  @override
  String get maxUnitSeconds => 's';

  @override
  String get maxUnitMinutes => 'min';

  @override
  String get maxTestsTraineeIntro =>
      'Consulta los resultados registrados por tu entrenador, compara tus progresos y abre el historial completo de cada ejercicio.';

  @override
  String get maxTestsTrainerIntro =>
      'Consulta los progresos por ejercicio, añade resultados y gestiona las notas privadas del entrenador.';

  @override
  String get maxTestsSearch => 'Buscar ejercicios';

  @override
  String get maxTestsLatest => 'Último resultado';

  @override
  String get maxTestsChange => 'Cambio';

  @override
  String get maxTestsHistory => 'Historial completo';

  @override
  String get maxTestsNoResults =>
      'Todavía no hay resultados. Tu entrenador puede registrar tus primeras pruebas.';

  @override
  String get maxTestsNoMatches =>
      'No hay resultados con estos filtros. Cambia la categoría, la búsqueda o el período.';

  @override
  String get maxTestsLoadError =>
      'No se pudieron cargar las pruebas máximas. Comprueba la conexión e inténtalo de nuevo.';

  @override
  String get homeMascotAuraSwitch =>
      'Toca para cambiar el aura. La elección se guarda en este dispositivo.';

  @override
  String get homeMascotAuraDragonBall => 'Aura de Dragon Ball';

  @override
  String get homeMascotAuraNaruto => 'Aura de Naruto';

  @override
  String get trainerFinalWeekLabel => 'Última semana';

  @override
  String get trainerFinalWeekTitle => 'Alumnos en su última semana';

  @override
  String get homeMascotTitle => 'Pequeño atleta en Inicio';

  @override
  String get homeMascotDescription =>
      'Muestra un personaje que se ejercita continuamente en Inicio. Desactivado por defecto. Se guarda en este dispositivo y respeta el movimiento reducido.';

  @override
  String exerciseGalleryOpen(String exercise) {
    return 'Ver imágenes de $exercise';
  }

  @override
  String get exerciseGalleryView => 'Ver imagen';

  @override
  String get exerciseGalleryReference =>
      'Ilustración de referencia. Sigue las indicaciones de tu entrenador.';

  @override
  String get exerciseGalleryUnavailable => 'Imagen no disponible';

  @override
  String get exerciseGalleryZoomHint => 'Pellizca para ampliar';

  @override
  String exerciseGalleryPosition(int current, int total) {
    return '$current de $total';
  }

  @override
  String get trainerPaymentAmountInvalid =>
      'Introduce un importe válido igual o superior a cero.';

  @override
  String get copy => 'Copiar';

  @override
  String get copied => 'Copiado';

  @override
  String get privacyPolicyTitle => 'Política de privacidad';

  @override
  String get registrationPrivacyNotice =>
      'Antes de crear una cuenta, consulta cómo Calisync usa tus datos, incluido el acceso de entrenadores y administradores y las vistas previas de notificaciones.';

  @override
  String get privacySettingsDescription =>
      'Consulta cómo se tratan tu cuenta, entrenamientos, fotos y notificaciones y cómo solicitar su eliminación.';

  @override
  String get privacyPolicyOpenError =>
      'No se pudo abrir la política. Abre esta dirección en tu navegador:';

  @override
  String get waitingForTrainerTitle => 'Esperando a tu entrenador';

  @override
  String get waitingForTrainerDescription =>
      'Tu acceso al entrenamiento aún no está activo. Contacta con tu entrenador para acordar o confirmar el pago. Puedes gestionar tu perfil y cuenta, leer comentarios y consultar las guías de ejercicios.';

  @override
  String get trainingAccessChecking => 'Comprobando acceso al entrenamiento…';

  @override
  String get trainingAccessErrorTitle => 'No se pudo comprobar el acceso';

  @override
  String get trainingAccessErrorDescription =>
      'Comprueba tu conexión y reintenta. El perfil, los ajustes y cerrar sesión siguen disponibles.';

  @override
  String get trainingAccessRefresh => 'Comprobar de nuevo';

  @override
  String get accountSettingsTitle => 'Ajustes';

  @override
  String get deleteAccountTitle => 'Eliminar cuenta';

  @override
  String get deleteAccountConfirmation =>
      '¿Eliminar permanentemente tu cuenta, fotos, planes de alumno, comentarios, progreso y pagos? No se puede deshacer. Las cuentas y el historial de otros usuarios se conservan.';

  @override
  String get deleteAccountDescription =>
      'Elimina permanentemente tu cuenta y sus datos asociados.';

  @override
  String get deleteAccountProgress => 'Eliminando cuenta…';

  @override
  String get deleteAccountError =>
      'No se pudo completar la eliminación. Reintenta o contacta con dipaoloigor@gmail.com.';

  @override
  String get appTitle => 'Calisync';

  @override
  String get authErrorMessage => 'Error de autenticación';

  @override
  String get navHome => 'Inicio';

  @override
  String get navGuides => 'Guías';

  @override
  String get navProfile => 'Perfil';

  @override
  String get navTerminology => 'Terminología';

  @override
  String get settingsThemeTitle => 'Tema';

  @override
  String get themeDefaultLabel => 'Predeterminado';

  @override
  String get themeBlackLabel => 'Negro';

  @override
  String get themePinkLabel => 'Rosa';

  @override
  String get themeRedLabel => 'Rojo';

  @override
  String get themeBlueLabel => 'Azul';

  @override
  String get themeYellowLabel => 'Amarillo';

  @override
  String get themePurpleLabel => 'Morado';

  @override
  String get themeOrangeLabel => 'Naranja';

  @override
  String get onboardingTitleOne => 'Desarrolla fuerza.\nDomina el movimiento.';

  @override
  String get onboardingDescriptionOne =>
      'Tu entrenamiento de calistenia, en un solo lugar.';

  @override
  String get onboardingTitleTwo => 'Mira tu\nprogreso.';

  @override
  String get onboardingDescriptionTwo =>
      'Registra repeticiones, tiempos y cada avance.';

  @override
  String get onboardingTitleThree => 'Haz del entrenamiento\nun hábito.';

  @override
  String get onboardingDescriptionThree =>
      'Tu próxima sesión, lista cuando quieras.';

  @override
  String get onboardingSkip => 'Saltar';

  @override
  String get onboardingBack => 'Atrás';

  @override
  String get onboardingNext => 'Continuar';

  @override
  String get guidesTitle => 'Habilidades';

  @override
  String get guidesSubtitle =>
      'Explora técnicas, áreas de enfoque y consejos para cada habilidad.';

  @override
  String get guidesLoadError =>
      'No se pueden cargar las guías de habilidades en este momento.';

  @override
  String get guidesPrimaryFocus => 'Enfoque principal';

  @override
  String get guidesCoachTip => 'Consejo del entrenador';

  @override
  String get difficultyBeginner => 'Principiante';

  @override
  String get difficultyIntermediate => 'Intermedio';

  @override
  String get difficultyAdvanced => 'Avanzado';

  @override
  String get homeLoadErrorTitle => 'No se pueden cargar los entrenamientos';

  @override
  String get retry => 'Reintentar';

  @override
  String get homeCoachTipTitle => 'Consejo del entrenador';

  @override
  String get homeCoachTipPlaceholder =>
      'El último consejo de tu entrenador aparecerá aquí.';

  @override
  String homeGreeting(String name) {
    return 'Hola, $name!';
  }

  @override
  String get homeMotivationalSentence1 => '¿LISTO PARA SUPERARTE?';

  @override
  String get homeMotivationalSentence2 => '¡HOY PUEDES MEJORAR!';

  @override
  String get homeMotivationalSentence3 => '¿LISTO PARA DARLO TODO?';

  @override
  String get homeMotivationalSentence4 => 'LO MEJOR ESTÁ POR VENIR';

  @override
  String get homeMotivationalSentence5 => '¿LISTO PARA PROGRESAR?';

  @override
  String get homeMotivationalSentence6 => 'TU PRÓXIMO RETO TE ESPERA';

  @override
  String get homeMotivationalSentence7 => 'HOY PUEDES HACER MÁS';

  @override
  String get homeMotivationalSentence8 => 'NO DEJES DE MEJORAR';

  @override
  String get homeMotivationalSentence9 => 'CONSTRUYE TU MEJOR VERSIÓN';

  @override
  String get homeMotivationalSentence10 => 'UN PASO ADELANTE, CADA DÍA';

  @override
  String get homeViewStats => 'Ver estadísticas';

  @override
  String get homeProgressTitle => 'Progreso mensual';

  @override
  String get homeProgressWorkoutsLabel => 'Entrenamientos';

  @override
  String get homeProgressTimeTrainedLabel => 'Tiempo entrenado';

  @override
  String homeProgressTimeValue(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get homeProgressNoPlan =>
      'Todavía no hay ningún plan de entrenamiento disponible.';

  @override
  String get homePlanStatsDaysLabel => 'Días';

  @override
  String get homePlanStatsExercisesLabel => 'Ejercicios';

  @override
  String get workoutPlanTitle => 'Plan de entrenamiento';

  @override
  String get workoutPlanPdfView => 'Ver PDF del entrenador';

  @override
  String get workoutPlanPdfError =>
      'No se pudo cargar el PDF del plan. Inténtalo de nuevo.';

  @override
  String get traineeFeedbackTitle => 'Mis comentarios';

  @override
  String get traineeFeedbackSubtitle =>
      'Cuéntale a tu entrenador cómo te sientes y cómo va el plan.';

  @override
  String get traineeFeedbackQuestionLabel =>
      '¿Cómo se sintió tu entrenamiento?';

  @override
  String get traineeFeedbackQuestionHint =>
      'Comparte lo que va bien o lo que necesita atención.';

  @override
  String get traineeFeedbackFeelingLabel => '¿Cómo te sientes hoy?';

  @override
  String get traineeFeedbackFeelingHint =>
      'Elige una opción antes de enviar tus comentarios.';

  @override
  String get traineeFeedbackFeelingRequired =>
      'Elige cómo te sientes antes de completar el entrenamiento.';

  @override
  String get traineeFeedbackFeelingVeryBad => 'Muy mal';

  @override
  String get traineeFeedbackFeelingBad => 'Mal';

  @override
  String get traineeFeedbackFeelingOk => 'Regular';

  @override
  String get traineeFeedbackFeelingGood => 'Bien';

  @override
  String get traineeFeedbackFeelingVeryGood => 'Muy bien';

  @override
  String get traineeFeedbackSubmit => 'Enviar feedback';

  @override
  String get traineeFeedbackSubmitted =>
      'Feedback guardado. Lo compartiremos con tu entrenador.';

  @override
  String get traineeFeedbackLoadFailed =>
      'No se pudo cargar el feedback en este momento.';

  @override
  String get traineeFeedbackDelete => 'Eliminar feedback';

  @override
  String get traineeFeedbackDeleteTitle => '¿Eliminar el feedback?';

  @override
  String get traineeFeedbackDeleteMessage =>
      '¿Eliminar este feedback? Esta acción no se puede deshacer.';

  @override
  String get bugReportSettingsTitle => 'Informar de un problema';

  @override
  String get bugReportSettingsSubtitle =>
      '¿Has encontrado un error? Ayúdanos a solucionarlo.';

  @override
  String get bugReportTitle => 'Informe de error';

  @override
  String get bugReportTitleLabel => 'Título';

  @override
  String get bugReportTitleHint => 'Resume el problema';

  @override
  String get bugReportDescriptionLabel => 'Descripción';

  @override
  String get bugReportDescriptionHint => 'Describe lo que ha ocurrido';

  @override
  String get bugReportStepsLabel => 'Pasos para reproducirlo (opcional)';

  @override
  String get bugReportStepsHint => 'Indica los pasos que has seguido';

  @override
  String get bugReportExpectedResultLabel => 'Resultado esperado (opcional)';

  @override
  String get bugReportExpectedResultHint => '¿Qué esperabas que ocurriera?';

  @override
  String get bugReportActualResultLabel => 'Resultado obtenido (opcional)';

  @override
  String get bugReportActualResultHint => '¿Qué ocurrió en su lugar?';

  @override
  String get bugReportSubmit => 'Enviar informe';

  @override
  String get bugReportSubmitted => 'Informe enviado. Gracias por ayudarnos.';

  @override
  String bugReportSubmitError(String error) {
    return 'No se pudo enviar el informe: $error';
  }

  @override
  String get bugReportRequired => 'Este campo es obligatorio.';

  @override
  String get adminBugReportsTitle => 'Informes de errores';

  @override
  String get adminBugReportsSubtitle =>
      'Consulta y gestiona los problemas comunicados por los usuarios.';

  @override
  String get adminBugReportsSearch => 'Buscar informes';

  @override
  String get adminBugReportsEmpty => 'No hay informes.';

  @override
  String get adminBugReportsNoResults => 'No hay informes coincidentes.';

  @override
  String adminBugReportsLoadError(String error) {
    return 'No se pudieron cargar los informes\n$error';
  }

  @override
  String get adminBugReportDetailTitle => 'Detalles del informe';

  @override
  String get adminBugReportReporter => 'ID del informante';

  @override
  String get adminBugReportSubmittedAt => 'Fecha de envío';

  @override
  String get adminBugReportStatus => 'Estado';

  @override
  String get adminBugReportStatusOpen => 'Abierto';

  @override
  String get adminBugReportStatusInProgress => 'En curso';

  @override
  String get adminBugReportStatusResolved => 'Resuelto';

  @override
  String get adminBugReportDescription => 'Descripción';

  @override
  String get adminBugReportReproductionSteps => 'Pasos para reproducirlo';

  @override
  String get adminBugReportExpectedBehavior => 'Resultado esperado';

  @override
  String get adminBugReportActualBehavior => 'Resultado obtenido';

  @override
  String get adminBugReportPlatform => 'Plataforma';

  @override
  String get adminBugReportAppVersion => 'Versión de la aplicación';

  @override
  String get adminBugReportUnavailable => 'No especificado';

  @override
  String get adminBugReportChangeStatus => 'Cambiar estado';

  @override
  String get adminBugReportStatusUpdated =>
      'Se actualizó el estado del informe.';

  @override
  String adminBugReportUpdateFailed(String error) {
    return 'No se pudo actualizar el informe: $error';
  }

  @override
  String get adminBugReportDelete => 'Eliminar informe';

  @override
  String get adminBugReportDeleteTitle => '¿Eliminar este informe?';

  @override
  String get adminBugReportDeleteMessage =>
      'El informe se eliminará permanentemente. Esta acción no se puede deshacer.';

  @override
  String get adminBugReportDeleted => 'Informe eliminado.';

  @override
  String adminBugReportDeleteFailed(String error) {
    return 'No se pudo eliminar el informe: $error';
  }

  @override
  String get refresh => 'Actualizar';

  @override
  String get homeEmptyTitle => 'No hay entrenamientos disponibles';

  @override
  String get homeEmptyDescription =>
      'Contacta a tu entrenador para recibir un nuevo plan.';

  @override
  String get homePlanDefaultTitle => 'Plan de entrenamiento';

  @override
  String get homePlanLatestLabel => 'Último plan';

  @override
  String homePlanStartedLabel(String date) {
    return 'Iniciado $date';
  }

  @override
  String get unauthenticated => 'Usuario no autenticado';

  @override
  String get defaultExerciseName => 'Ejercicio';

  @override
  String get trainingHeaderExercise => 'Ejercicio';

  @override
  String get trainingHeaderExercises => 'Ejercicios';

  @override
  String get trainingHeaderSets => 'Series';

  @override
  String get trainingHeaderReps => 'Repeticiones';

  @override
  String get trainingTodayTitle => 'Entrenamiento de hoy';

  @override
  String get trainingStartWorkout => 'Iniciar entrenamiento';

  @override
  String get trainingMarkAsCompleted => 'Marcar como completado';

  @override
  String get trainingWorkoutCompleted => 'Entrenamiento completado';

  @override
  String get trainingIncompleteTitle => 'Atención';

  @override
  String trainingIncompleteMessage(int count) {
    return 'No todos los ejercicios se han completado ($count).';
  }

  @override
  String get trainingIncompleteOptionIgnore =>
      'Ignorar ejercicios no completados y marcar como completado';

  @override
  String get trainingIncompleteOptionCompleteAll =>
      'Marcar todos los ejercicios y el entrenamiento como completados';

  @override
  String trainingDurationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get trainingCompletionSaved => 'Día de entrenamiento actualizado';

  @override
  String trainingCompletionError(Object error) {
    return 'No se pudo actualizar el entrenamiento: $error';
  }

  @override
  String get trainingCompletionUnavailable =>
      'No se puede actualizar este día de entrenamiento.';

  @override
  String get trainingExerciseCompletionSaved => 'Ejercicio actualizado';

  @override
  String trainingExerciseCompletionError(Object error) {
    return 'No se pudo actualizar el ejercicio: $error';
  }

  @override
  String get trainingExerciseCompletionUnavailable =>
      'No se puede actualizar este ejercicio.';

  @override
  String get trainingExerciseNotesTitle => 'Notas';

  @override
  String get trainingExerciseYourNotesLabel => 'Tus notas';

  @override
  String get trainingExerciseSaveNotes => 'Guardar notas';

  @override
  String get trainingExerciseResolvedLabel => 'Marcar como resuelto';

  @override
  String get trainingExerciseNotesSaved => 'Notas actualizadas';

  @override
  String trainingExerciseNotesError(Object error) {
    return 'No se pudieron actualizar las notas: $error';
  }

  @override
  String get trainingExerciseFeedbackTitle => 'Feedback del ejercicio';

  @override
  String get trainingExerciseFeedbackHint =>
      'Añade feedback para este ejercicio completado.';

  @override
  String get trainingExerciseFeedbackLabel => '¿Cómo se sintió este ejercicio?';

  @override
  String get trainingExerciseSaveFeedback => 'Guardar feedback';

  @override
  String get trainingExerciseFeedbackSaved =>
      'Feedback del ejercicio actualizado';

  @override
  String trainingExerciseFeedbackError(Object error) {
    return 'No se pudo actualizar el feedback del ejercicio: $error';
  }

  @override
  String get trainingExerciseRepsTitle => 'Repeticiones completadas';

  @override
  String get trainingExerciseRepsHint =>
      'Cuenta las repeticiones completadas y guarda el resultado.';

  @override
  String get trainingExerciseRepsDecrease => 'Disminuir repeticiones';

  @override
  String get trainingExerciseRepsIncrease => 'Aumentar repeticiones';

  @override
  String trainingExerciseRepsCount(int count) {
    return '$count repeticiones completadas';
  }

  @override
  String get trainingExerciseSaveReps => 'Guardar reps';

  @override
  String get trainingExerciseRepsSaved => 'Repeticiones actualizadas';

  @override
  String trainingExerciseRepsError(Object error) {
    return 'No se pudieron actualizar las repeticiones: $error';
  }

  @override
  String logoutError(Object error) {
    return 'Error al cerrar sesión: $error';
  }

  @override
  String get profileFallbackName => 'Usuario';

  @override
  String get userNotFound => 'Usuario no encontrado en la base de datos';

  @override
  String get profileLoadError => 'Error al cargar los datos';

  @override
  String get profileNoData => 'No hay datos disponibles';

  @override
  String get profileEmailUnavailable => 'Correo electrónico no disponible';

  @override
  String get profileStatusActive => 'Cuenta activa';

  @override
  String get profileStatusInactive => 'Cuenta inactiva';

  @override
  String get profilePlanActive => 'Plan activo';

  @override
  String get profilePlanExpired => 'Plan caducado';

  @override
  String get profileUsername => 'Nombre de usuario';

  @override
  String get profileNotSet => 'No establecido';

  @override
  String get profileWeight => 'Peso';

  @override
  String profileWeightValue(String weight) {
    return '$weight kg';
  }

  @override
  String get profileHeight => 'Altura';

  @override
  String profileHeightValue(String height) {
    return '$height cm';
  }

  @override
  String get profileMaxTestsTitle => 'Seguimiento de pruebas máximas';

  @override
  String get profileMaxTestsPeriodLabel => 'Período';

  @override
  String get profileMaxTestsPeriodMonth => 'Último mes';

  @override
  String get profileMaxTestsPeriodHalfYear => 'Últimos 6 meses';

  @override
  String get profileMaxTestsPeriodYear => 'Último año';

  @override
  String get profileMaxTestsPeriodAll => 'Todo el tiempo';

  @override
  String get profileMaxTestsBestPeriodLabel =>
      'Mejor en el período seleccionado';

  @override
  String get profileMaxTestsRefresh => 'Actualizar';

  @override
  String profileMaxTestsHistoryDeltaLabel(String delta) {
    return 'Cambio $delta';
  }

  @override
  String get profileMaxTestsHistoryFirstEntry => 'Primer intento registrado';

  @override
  String get profileMaxTestsBestLabel => 'Mejor marca';

  @override
  String get profileEdit => 'Editar perfil';

  @override
  String get profileEditSubtitle => 'Actualiza tus datos personales';

  @override
  String get profileSettingsSubtitle =>
      'Tema, privacidad y gestión de la cuenta';

  @override
  String get profileLanguageSettingsTitle => 'Idioma';

  @override
  String get profileLanguageSettingsSubtitle => 'Elige el idioma de la app';

  @override
  String get profileEditTitle => 'Editar perfil';

  @override
  String get profileEditFullNameLabel => 'Nombre completo';

  @override
  String get profileEditFullNameHint => '¿Cómo quieres que te llamemos?';

  @override
  String get profileEditWeightLabel => 'Peso';

  @override
  String get profileEditWeightHint => 'Introduce tu peso en kg (opcional)';

  @override
  String get profileEditWeightInvalid => 'Introduce un peso positivo válido.';

  @override
  String get profileEditHeightLabel => 'Altura';

  @override
  String get profileEditHeightHint => 'Introduce tu altura en cm (opcional)';

  @override
  String get profileEditHeightInvalid =>
      'Introduce una altura positiva válida.';

  @override
  String get profilePhotoEdit => 'Cambiar foto';

  @override
  String get profileEditCancel => 'Cancelar';

  @override
  String get profileEditSave => 'Guardar cambios';

  @override
  String get profileEditSuccess => 'Perfil actualizado correctamente';

  @override
  String profileEditError(Object error) {
    return 'No se pudo actualizar el perfil: $error';
  }

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get languageSystemLabel => 'Predeterminado del sistema';

  @override
  String get languageEnglishLabel => 'Inglés';

  @override
  String get languageItalianLabel => 'Italiano';

  @override
  String get languageSpanishLabel => 'Español';

  @override
  String redirectError(Object error) {
    return 'Error durante la redirección: $error';
  }

  @override
  String linkError(Object error) {
    return 'Error de enlace: $error';
  }

  @override
  String get missingFieldsError =>
      'Por favor completa todos los campos obligatorios.';

  @override
  String get passwordMismatch => 'Las contraseñas no coinciden.';

  @override
  String get invalidCredentials =>
      'El correo electrónico o la contraseña no son correctos.';

  @override
  String get emailNotConfirmed =>
      'Confirma tu dirección de correo electrónico antes de iniciar sesión.';

  @override
  String get emailAlreadyRegistered =>
      'Ya existe una cuenta con esta dirección de correo electrónico.';

  @override
  String get weakPassword =>
      'La contraseña no cumple los requisitos de seguridad.';

  @override
  String get invalidEmail =>
      'Introduce una dirección de correo electrónico válida.';

  @override
  String get signupDisabled =>
      'El registro no está disponible en este momento.';

  @override
  String get authTooManyRequests =>
      'Has realizado demasiadas solicitudes. Inténtalo de nuevo más tarde.';

  @override
  String get authServiceUnavailable =>
      'El servicio no está disponible temporalmente. Inténtalo de nuevo más tarde.';

  @override
  String get authOperationFailed =>
      'No se pudo completar la operación. Inténtalo de nuevo.';

  @override
  String get signupEmailCheck =>
      '¡Registro completo! Revisa tu correo para confirmar la cuenta.';

  @override
  String unexpectedError(Object error) {
    return 'Error inesperado: $error';
  }

  @override
  String get loginGreeting => '¿Listo para tu próxima sesión?';

  @override
  String get signupGreeting => 'Crea tu cuenta para empezar.';

  @override
  String get emailLabel => 'Correo electrónico';

  @override
  String get passwordLabel => 'Contraseña';

  @override
  String get confirmPasswordLabel => 'Confirmar contraseña';

  @override
  String get loginButton => 'Iniciar sesión';

  @override
  String get signupButton => 'Crear cuenta';

  @override
  String get noAccountPrompt => '¿No tienes cuenta? Regístrate';

  @override
  String get existingAccountPrompt => '¿Ya tienes cuenta? Inicia sesión';

  @override
  String get forgotPasswordLink => '¿Olvidaste tu contraseña?';

  @override
  String passwordResetEmailSent(String email) {
    return 'Enlace de restablecimiento enviado a $email. Revisa tu bandeja de entrada.';
  }

  @override
  String get passwordResetEmailMissing =>
      'Introduce tu correo para recibir un enlace de restablecimiento.';

  @override
  String get passwordResetDialogTitle => 'Elige una nueva contraseña';

  @override
  String get passwordResetDialogDescription =>
      'Introduce una nueva contraseña para asegurar tu cuenta.';

  @override
  String get passwordResetNewPasswordLabel => 'Nueva contraseña';

  @override
  String get passwordResetConfirmPasswordLabel => 'Confirmar nueva contraseña';

  @override
  String get passwordResetMismatch => 'Las contraseñas no coinciden.';

  @override
  String get passwordResetSuccess =>
      'Contraseña actualizada correctamente. Puedes seguir usando la app.';

  @override
  String get passwordResetSubmit => 'Actualizar contraseña';

  @override
  String get cancel => 'Cancelar';

  @override
  String get add => 'Añadir';

  @override
  String get start => 'Iniciar';

  @override
  String get timerTitle => 'Temporizador';

  @override
  String get timerModeAmrap => 'AMRAP';

  @override
  String get timerModeEmom => 'EMOM';

  @override
  String get timerModeForTime => 'FOR TIME';

  @override
  String get timerModeTabata => 'TABATA';

  @override
  String get timerWorkoutDuration => 'Duración (min)';

  @override
  String get timerWorkoutUnlimited => 'Durante el mayor tiempo posible';

  @override
  String get timerWorkoutElapsed => 'Tiempo transcurrido';

  @override
  String timerWorkoutMinute(int minute) {
    return 'Minuto $minute';
  }

  @override
  String get timerTabataWork => 'Trabajo';

  @override
  String get timerTabataRest => 'Descanso';

  @override
  String get timerWorkoutFinish => 'Terminar';

  @override
  String get timerWorkoutComplete => 'COMPLETADO';

  @override
  String get timerPhasePrepare => 'PREPÁRATE';

  @override
  String get timerAmrapReps => 'Repeticiones';

  @override
  String get timerAmrapAddRep => 'Añadir';

  @override
  String get timerChangeModeTitle => '¿Cambiar temporizador?';

  @override
  String get timerChangeModeWarning =>
      'Si cambias de temporizador, perderás el progreso del actual.';

  @override
  String get timerChangeModeConfirm => 'Cambiar';

  @override
  String get timerPhaseWork => 'TRABAJO';

  @override
  String get timerPhaseRest => 'DESCANSO';

  @override
  String get timerRoundsLabel => 'Rondas';

  @override
  String get timerControlPause => 'PAUSAR';

  @override
  String get timerControlPlay => 'REPRODUCIR';

  @override
  String get timerControlReset => 'REINICIAR';

  @override
  String weekNumber(int week) {
    return 'Semana $week';
  }

  @override
  String get defaultWorkoutTitle => 'Entrenamiento';

  @override
  String get terminologyTitle => 'Terminología';

  @override
  String get traineeFeedbackAnsweredTitle => 'Tus comentarios';

  @override
  String get traineeFeedbackAnsweredEmpty =>
      'Todavía no has enviado comentarios.';

  @override
  String get traineeFeedbackPendingChip => 'Esperando al entrenador';

  @override
  String get traineeFeedbackAnsweredChip => 'Respondido';

  @override
  String get traineeFeedbackSentAt => 'Enviado:';

  @override
  String get traineeFeedbackAnsweredAt => 'Respondido:';

  @override
  String get traineeFeedbackTrainerAnswer => 'Respuesta del entrenador';

  @override
  String get traineeFeedbackLastAnsweredTitle =>
      'Última respuesta del entrenador';

  @override
  String get traineeFeedbackYourMessage => 'Tu mensaje';

  @override
  String get traineeFeedbackAnsweredAtHome => 'Respondido el';

  @override
  String get trainerMenuGroup => 'ENTRENADOR';

  @override
  String get trainerNavDashboard => 'Panel del entrenador';

  @override
  String get trainerNavTrainees => 'Mis alumnos';

  @override
  String get trainerNavFeedback => 'Comentarios de los alumnos';

  @override
  String get trainerNavPayments => 'Pagos de alumnos';

  @override
  String get trainerWorkspaceTitle => 'Área del entrenador';

  @override
  String get trainerWorkspaceSubtitle =>
      'Tus atletas asignados y su actividad reciente.';

  @override
  String get trainerAssignedTrainees => 'Alumnos asignados';

  @override
  String get trainerUnreadFeedback => 'Feedback sin leer';

  @override
  String trainerWorkoutFeeling(String feeling) {
    return 'Sensación: $feeling';
  }

  @override
  String get trainerActivePlans => 'Planes activos';

  @override
  String get trainerOverdue => 'Vencido';

  @override
  String get trainerTraineesTitle => 'Alumnos';

  @override
  String get trainerNoAssignedTrainees =>
      'Todavía no tienes alumnos asignados.';

  @override
  String get trainerStatusActive => 'Activo';

  @override
  String get trainerPlanProgress => 'Progreso del plan';

  @override
  String get trainerOpenProgram => 'Abrir programa';

  @override
  String get trainerSearchTrainees => 'Buscar alumnos';

  @override
  String trainerAssignedCount(int count) {
    return '$count alumnos asignados';
  }

  @override
  String get trainerNoMatchingTrainees => 'No hay alumnos coincidentes.';

  @override
  String get trainerFilterAll => 'Todos';

  @override
  String get trainerFilterUnread => 'Sin leer';

  @override
  String get trainerFilterAnswered => 'Respondidos';

  @override
  String get trainerNoFeedbackInView => 'No hay feedback en esta vista.';

  @override
  String get trainerStatusRead => 'Leído';

  @override
  String get trainerStatusUnread => 'Sin leer';

  @override
  String get trainerYourAnswer => 'Tu respuesta';

  @override
  String get trainerReplyHint => 'Responder al alumno';

  @override
  String get trainerSendAnswer => 'Enviar respuesta';

  @override
  String get trainerMarkUnread => 'Marcar como no leído';

  @override
  String get trainerMarkRead => 'Marcar como leído';

  @override
  String get trainerFeedbackMarkedRead =>
      'Marcado como leído. Todavía puedes encontrarlo en Todos.';

  @override
  String get trainerFeedbackMarkedUnread => 'Marcado como no leído.';

  @override
  String get trainerAnswerRequired => 'Escribe primero una respuesta.';

  @override
  String get trainerPaid => 'Pagado';

  @override
  String get trainerReceived => 'Recibido';

  @override
  String get trainerMonthlyAmount => 'Importe mensual';

  @override
  String get trainerPaymentNotes => 'Notas del pago';

  @override
  String get trainerAppAccessActive => 'Acceso a la app activo';

  @override
  String trainerLoadToolsError(String error) {
    return 'No se pudieron cargar las herramientas del entrenador\n$error';
  }

  @override
  String get trainerRetry => 'Reintentar';

  @override
  String get trainerOverviewTab => 'Resumen';

  @override
  String get trainerPlanTab => 'Plan';

  @override
  String get trainerHistoryTab => 'Historial';

  @override
  String trainerLoadProgramError(String error) {
    return 'No se pudo cargar el programa\n$error';
  }

  @override
  String get trainerAthleteData => 'Datos del atleta';

  @override
  String get trainerNameLabel => 'Nombre';

  @override
  String get trainerWeightLabel => 'Peso';

  @override
  String get trainerPaymentLabel => 'Pago';

  @override
  String get trainerOnTime => 'Al día';

  @override
  String get trainerProgressLabel => 'Progreso';

  @override
  String get trainerCoachTip => 'Consejo del entrenador';

  @override
  String get trainerCoachTipHint => 'Visible para el alumno en la app';

  @override
  String get trainerPrivateNotes => 'Notas privadas del entrenador';

  @override
  String get trainerSave => 'Guardar';

  @override
  String get trainerCoachFieldsSaved => 'Consejo y notas privadas guardados.';

  @override
  String get trainerTrainingCalendar => 'Calendario de entrenamientos';

  @override
  String get trainerNoScheduledDays => 'No hay días programados.';

  @override
  String trainerShowMoreDays(int count) {
    return 'Mostrar $count días más';
  }

  @override
  String get trainerShowLessDays => 'Mostrar menos días';

  @override
  String get trainerFeedbackTitle => 'Feedback';

  @override
  String get trainerNoFeedbackYet => 'Todavía no hay feedback.';

  @override
  String get trainerCreateWorkoutPlan => 'Crear plan de entrenamiento';

  @override
  String get trainerImportPdf => 'Importar PDF';

  @override
  String get trainerImportingPdf => 'Leyendo PDF…';

  @override
  String get trainerPdfPreviewTitle => 'Revisar el plan importado';

  @override
  String get trainerPdfPlanName => 'Nombre del plan';

  @override
  String trainerPdfSummary(int days, int exercises) {
    return 'Se detectaron $days días y $exercises ejercicios';
  }

  @override
  String trainerPdfDaySummary(String week, String day, int exercises) {
    return 'Semana $week · Día $day: $exercises ejercicios';
  }

  @override
  String get trainerPdfConfirmImport => 'Importar plan';

  @override
  String get trainerPdfImportSuccess =>
      'Plan de entrenamiento importado correctamente.';

  @override
  String get trainerPdfImportFailed =>
      'No se pudo importar el PDF. Comprueba que contenga tablas de entrenamiento DÍA A–G.';

  @override
  String get trainerPdfFileUnavailable =>
      'El PDF no es válido o supera los 25 MB. Selecciona otro archivo.';

  @override
  String get trainerNoPlans => 'No hay planes creados.';

  @override
  String get trainerWorkoutPlanFallback => 'Plan de entrenamiento';

  @override
  String get trainerExportPlanRecap => 'Exportar resumen';

  @override
  String get trainerPlanRecapExported => 'Resumen PDF guardado.';

  @override
  String trainerPlanRecapExportFailed(String error) {
    return 'No se pudo exportar el resumen: $error';
  }

  @override
  String get trainerPlanRecapAthlete => 'Alumno';

  @override
  String get trainerPlanRecapStartsOn => 'Fecha de inicio';

  @override
  String get trainerPlanRecapStatus => 'Estado';

  @override
  String get trainerPlanRecapNotes => 'Notas del plan';

  @override
  String get trainerPlanRecapDayNotes => 'Notas del día';

  @override
  String get trainerPlanRecapPrescription => 'Qué debe hacer';

  @override
  String get trainerPlanRecapRepetitions => 'Repeticiones';

  @override
  String get trainerPlanRecapCompleted => 'Completado';

  @override
  String get trainerPlanRecapNotCompleted => 'No completado';

  @override
  String get trainerPlanRecapTraineeNotes => 'Notas del alumno';

  @override
  String get trainerPlanRecapFeedback => 'Feedback del alumno';

  @override
  String get trainerMaxTests => 'Pruebas máximas';

  @override
  String get trainerNoMaxTests => 'No hay pruebas máximas.';

  @override
  String get trainerAddMaxTest => 'Añadir prueba máxima';

  @override
  String get trainerMaxTestExercise => 'Ejercicio';

  @override
  String get trainerMaxTestExerciseRequired => 'Selecciona un ejercicio.';

  @override
  String get trainerMaxTestOther => 'Otro';

  @override
  String get trainerMaxTestCustomExerciseName =>
      'Nombre del ejercicio personalizado';

  @override
  String get trainerMaxTestValue => 'Resultado';

  @override
  String get trainerMaxTestValueInvalid => 'Introduce un valor mayor que cero.';

  @override
  String get trainerMaxTestUnit => 'Unidad';

  @override
  String get trainerMaxTestDate => 'Fecha de la prueba';

  @override
  String get trainerMaxTestSaved => 'Prueba máxima guardada.';

  @override
  String get trainerMaxTestPrivateNotesHint =>
      'Visibles solo para los entrenadores asignados';

  @override
  String get trainerEditMaxTestNotes => 'Editar notas privadas';

  @override
  String get trainerMaxTestNotesUpdated =>
      'Notas de la prueba máxima actualizadas.';

  @override
  String trainerMaxTestSaveError(String error) {
    return 'No se pudo guardar la prueba máxima: $error';
  }

  @override
  String get trainerDeleteMaxTest => 'Eliminar prueba máxima';

  @override
  String get trainerDeleteMaxTestTitle => '¿Eliminar la prueba máxima?';

  @override
  String get trainerDeleteMaxTestMessage =>
      'El resultado se eliminará permanentemente.';

  @override
  String get trainerMaxTestDeleted => 'Prueba máxima eliminada.';

  @override
  String trainerMaxTestDeleteError(String error) {
    return 'No se pudo eliminar la prueba máxima: $error';
  }

  @override
  String get trainerWeightHistory => 'Historial de peso';

  @override
  String get trainerNoWeightEntries => 'No hay registros de peso.';

  @override
  String get trainerHeightHistory => 'Historial de altura';

  @override
  String get trainerNoHeightEntries => 'No hay registros de altura.';

  @override
  String get trainerPaymentHistory => 'Historial de pagos';

  @override
  String get trainerNoPayments => 'No hay pagos.';

  @override
  String get trainerTrainingDayFallback => 'Día de entrenamiento';

  @override
  String trainerExercisesCompleted(int completed, int total) {
    return '$completed/$total ejercicios completados';
  }

  @override
  String get trainerPlanCompleted => 'Completado';

  @override
  String get trainerExerciseFallback => 'Ejercicio';

  @override
  String get trainerEditExerciseTitle => 'Editar ejercicio';

  @override
  String get trainerExerciseName => 'Nombre del ejercicio';

  @override
  String get trainerExerciseDuration => 'Duración';

  @override
  String get trainerExerciseNotes => 'Notas del entrenador';

  @override
  String get trainerExerciseUpdated => 'Ejercicio actualizado correctamente.';

  @override
  String get trainerExerciseNameRequired =>
      'Introduce el nombre del ejercicio.';

  @override
  String get trainerExerciseDurationInvalid =>
      'Introduce una duración válida en minutos.';

  @override
  String trainerMinutesDuration(String minutes) {
    return '$minutes min';
  }

  @override
  String trainerExerciseResult(String minutes, String reps) {
    return '$minutes min · $reps rep.';
  }

  @override
  String trainerTraineeNote(String notes) {
    return 'Alumno: $notes';
  }

  @override
  String trainerTraineeExerciseFeedback(String comment) {
    return 'Comentario del ejercicio: $comment';
  }

  @override
  String get trainerDeletePlanTitle => '¿Eliminar el plan?';

  @override
  String trainerDeletePlanMessage(String title) {
    return '¿Eliminar “$title”?';
  }

  @override
  String get trainerCancel => 'Cancelar';

  @override
  String get trainerDelete => 'Eliminar';

  @override
  String get trainerDeleteFeedback => 'Eliminar feedback';

  @override
  String get trainerDeleteFeedbackTitle => '¿Eliminar el feedback?';

  @override
  String trainerDeleteFeedbackMessage(String name) {
    return '¿Eliminar este feedback de $name? Esta acción no se puede deshacer.';
  }

  @override
  String get trainerNewPlan => 'Nuevo plan de entrenamiento';

  @override
  String get trainerPlanName => 'Nombre del plan';

  @override
  String get trainerNotes => 'Notas';

  @override
  String get trainerCreate => 'Crear';

  @override
  String get adminMenuGroup => 'ADMINISTRACIÓN';

  @override
  String get adminNavConsole => 'Consola de administración';

  @override
  String get adminOverview => 'Resumen';

  @override
  String get adminUsers => 'Usuarios';

  @override
  String get adminAssignments => 'Asignaciones';

  @override
  String get adminTotalUsers => 'Usuarios totales';

  @override
  String get adminTrainees => 'Alumnos';

  @override
  String get adminTrainers => 'Entrenadores';

  @override
  String get adminSuspended => 'Suspendidos';

  @override
  String get adminNoUsers => 'No hay usuarios coincidentes.';

  @override
  String get adminNoAssignments => 'Todavía no hay asignaciones.';

  @override
  String get adminSearchAssignments => 'Buscar asignaciones';

  @override
  String get adminSearchUsers => 'Buscar usuarios';

  @override
  String get adminRoleAdmin => 'Administrador';

  @override
  String get adminRoleTrainer => 'Entrenador';

  @override
  String get adminRoleTrainee => 'Alumno';

  @override
  String get adminAccessActive => 'Acceso activo';

  @override
  String get adminAccessSuspended => 'Acceso suspendido';

  @override
  String get adminCurrentAccount => 'Tu cuenta';

  @override
  String get adminGrantTrainer => 'Conceder rol de entrenador';

  @override
  String get adminRevokeTrainer => 'Revocar rol de entrenador';

  @override
  String get adminSuspend => 'Suspender acceso';

  @override
  String get adminRestoreAccess => 'Restaurar acceso';

  @override
  String get adminConfirmSuspendTitle => '¿Suspender la cuenta?';

  @override
  String adminConfirmSuspendMessage(String name) {
    return '¿Suspender el acceso a la app de $name?';
  }

  @override
  String get adminConfirmRevokeTitle => '¿Revocar el rol de entrenador?';

  @override
  String adminConfirmRevokeMessage(String name) {
    return '¿Revocar el acceso de entrenador de $name? Se eliminarán sus asignaciones.';
  }

  @override
  String get adminCancel => 'Cancelar';

  @override
  String get adminConfirm => 'Confirmar';

  @override
  String get adminAssignmentTrainer => 'Entrenador';

  @override
  String get adminAssignmentTrainee => 'Alumno';

  @override
  String get adminAddAssignment => 'Añadir asignación';

  @override
  String get adminRemoveAssignment => 'Eliminar asignación';

  @override
  String adminLoadError(String error) {
    return 'No se pudieron cargar las herramientas de administración\n$error';
  }

  @override
  String adminActionFailed(String error) {
    return 'Error en la acción de administración: $error';
  }

  @override
  String get authWelcomeTitle => 'Bienvenido de nuevo.';

  @override
  String get authShowPassword => 'Mostrar contraseña';

  @override
  String get authHidePassword => 'Ocultar contraseña';
}
