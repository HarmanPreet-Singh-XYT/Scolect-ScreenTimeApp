// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appWindowTitle =>
      'Scolect - Seguimiento de Tiempo de Pantalla y Uso de Aplicaciones';

  @override
  String get appName => 'Scolect';

  @override
  String get appTitle => 'Tiempo de Pantalla Productivo';

  @override
  String get sidebarTitle => 'Tiempo de Pantalla';

  @override
  String get sidebarSubtitle => 'Código Abierto';

  @override
  String get startupDataStoreWarningTitle =>
      'No se pudieron cargar tus datos de uso';

  @override
  String startupDataStoreWarningBody(String path) {
    return 'Scolect no pudo abrir su almacenamiento de datos, por lo que no se está registrando el tiempo de pantalla. Los detalles se guardaron en $path.';
  }

  @override
  String get trayShowWindow => 'Mostrar Ventana';

  @override
  String get trayStartFocusMode => 'Iniciar Modo Enfoque';

  @override
  String get trayStopFocusMode => 'Detener Modo Enfoque';

  @override
  String get trayReports => 'Informes';

  @override
  String get trayAlertsLimits => 'Alertas y Límites';

  @override
  String get trayApplications => 'Aplicaciones';

  @override
  String get trayDisableNotifications => 'Desactivar Notificaciones';

  @override
  String get trayEnableNotifications => 'Activar Notificaciones';

  @override
  String get trayVersionPrefix => 'Versión: ';

  @override
  String trayVersion(String version) {
    return 'Versión: $version';
  }

  @override
  String get trayExit => 'Salir';

  @override
  String get navOverview => 'Resumen';

  @override
  String get navApplications => 'Aplicaciones';

  @override
  String get navAlertsLimits => 'Alertas y Límites';

  @override
  String get navReports => 'Informes';

  @override
  String get navFocusMode => 'Modo Enfoque';

  @override
  String get navBrowser => 'Navegador';

  @override
  String get navSettings => 'Configuración';

  @override
  String get navHelp => 'Ayuda';

  @override
  String get navPrivate => 'Privado';

  @override
  String get helpTitle => 'Ayuda';

  @override
  String get faqCategoryGeneral => 'Preguntas Generales';

  @override
  String get faqCategoryApplications => 'Gestión de Aplicaciones';

  @override
  String get faqCategoryReports => 'Análisis de Uso e Informes';

  @override
  String get faqCategoryAlerts => 'Alertas y Límites';

  @override
  String get faqCategoryFocusMode => 'Modo Enfoque y Temporizador Pomodoro';

  @override
  String get faqCategorySettings => 'Configuración y Personalización';

  @override
  String get faqCategoryBrowser => 'Extensión del Navegador';

  @override
  String get faqCategoryTroubleshooting => 'Solución de Problemas';

  @override
  String get faqGeneralQ1 =>
      '¿Cómo rastrea esta aplicación el tiempo de pantalla?';

  @override
  String get faqGeneralA1 =>
      'La aplicación monitorea el uso de tu dispositivo en tiempo real, rastreando el tiempo dedicado a diferentes aplicaciones. Proporciona información completa sobre tus hábitos digitales, incluyendo tiempo total de pantalla, tiempo productivo y uso específico por aplicación.';

  @override
  String get faqGeneralQ2 => '¿Qué hace que una aplicación sea \'Productiva\'?';

  @override
  String get faqGeneralA2 =>
      'Puedes marcar manualmente las aplicaciones como productivas en la sección \'Aplicaciones\'. Las aplicaciones productivas contribuyen a tu Puntuación de Productividad, que calcula el porcentaje de tiempo de pantalla dedicado a aplicaciones relacionadas con el trabajo o beneficiosas.';

  @override
  String get faqGeneralQ3 =>
      '¿Qué tan preciso es el seguimiento del tiempo de pantalla?';

  @override
  String get faqGeneralA3 =>
      'La aplicación utiliza seguimiento a nivel del sistema para proporcionar una medición precisa del uso de tu dispositivo. Captura el tiempo en primer plano de cada aplicación con un impacto mínimo en la batería.';

  @override
  String get faqGeneralQ4 =>
      '¿Puedo personalizar la categorización de mis aplicaciones?';

  @override
  String get faqGeneralA4 =>
      '¡Por supuesto! Puedes crear categorías personalizadas, asignar aplicaciones a categorías específicas y modificar fácilmente estas asignaciones en la sección \'Aplicaciones\'. Esto ayuda a crear análisis de uso más significativos.';

  @override
  String get faqGeneralQ5 =>
      '¿Qué información puedo obtener de esta aplicación?';

  @override
  String get faqGeneralA5 =>
      'La aplicación ofrece información completa que incluye Puntuación de Productividad, patrones de uso por hora del día, uso detallado de aplicaciones, seguimiento de sesiones de enfoque y análisis visuales como gráficos y diagramas circulares para ayudarte a entender y mejorar tus hábitos digitales.';

  @override
  String get faqGeneralQ6 => '¿Qué idiomas se admiten y cómo cambio el idioma?';

  @override
  String get faqGeneralA6 =>
      'El idioma se puede cambiar en Configuración, en la sección General; allí aparecen todos los idiomas disponibles. Las traducciones se generan con IA a partir del inglés, por lo que algunas pueden ser imperfectas. Si detectas un error, puedes informarlo con el botón Reportar Error en Configuración o abrir una incidencia en GitHub. ¡Las contribuciones de traducción son bienvenidas!';

  @override
  String get faqAppsQ1 =>
      '¿Cómo oculto aplicaciones específicas del seguimiento?';

  @override
  String get faqAppsA1 =>
      'En la sección \'Aplicaciones\', puedes alternar la visibilidad de las aplicaciones.';

  @override
  String get faqAppsQ2 => '¿Puedo buscar y filtrar mis aplicaciones?';

  @override
  String get faqAppsA2 =>
      'Sí, la sección de Aplicaciones incluye funcionalidad de búsqueda y opciones de filtrado. Puedes filtrar aplicaciones por categoría, estado de productividad, estado de seguimiento y visibilidad.';

  @override
  String get faqAppsQ3 =>
      '¿Qué opciones de edición están disponibles para las aplicaciones?';

  @override
  String get faqAppsA3 =>
      'Para cada aplicación, puedes editar: asignación de categoría, estado de productividad, seguimiento de uso, visibilidad en informes y establecer límites de tiempo diarios individuales.';

  @override
  String get faqAppsQ4 =>
      '¿Cómo se determinan las categorías de las aplicaciones?';

  @override
  String get faqAppsA4 =>
      'Las categorías iniciales son sugeridas por el sistema, pero tienes control total para crear, modificar y asignar categorías personalizadas según tu flujo de trabajo y preferencias.';

  @override
  String get faqAppsQ5 =>
      '¿Por qué una aplicación muestra un tiempo muy corto o cero?';

  @override
  String get faqAppsA5 =>
      'El seguimiento comienza desde el momento en que la aplicación se detecta por primera vez en primer plano. Si acabas de instalar Scolect, el uso histórico no está disponible: solo se registra el tiempo a partir de ahora. Los tiempos muy cortos suelen significar que cambiaste brevemente a esa aplicación y volviste a salir.';

  @override
  String get faqReportsQ1 => '¿Qué tipos de informes están disponibles?';

  @override
  String get faqReportsA1 =>
      'Los informes incluyen: Tiempo total de pantalla, Tiempo productivo, Aplicaciones más usadas, Sesiones de enfoque, Gráfico de tiempo de pantalla diario, Gráfico circular de desglose por categoría, Uso detallado de aplicaciones, Tendencias de uso semanal y Análisis de patrones de uso por hora del día.';

  @override
  String get faqReportsQ2 =>
      '¿Qué tan detallados son los informes de uso de aplicaciones?';

  @override
  String get faqReportsA2 =>
      'Los informes detallados de uso de aplicaciones muestran: Nombre de la aplicación, Categoría, Tiempo total dedicado, Estado de productividad, y ofrecen una sección de \'Acciones\' con información más profunda como resumen de uso, límites diarios, tendencias de uso y métricas de productividad.';

  @override
  String get faqReportsQ3 =>
      '¿Puedo analizar mis tendencias de uso a lo largo del tiempo?';

  @override
  String get faqReportsA3 =>
      '¡Sí! La aplicación proporciona comparaciones semana a semana, mostrando gráficos de uso de semanas anteriores, uso diario promedio, sesiones más largas y totales semanales para ayudarte a rastrear tus hábitos digitales.';

  @override
  String get faqReportsQ4 => '¿Qué es el análisis de \'Patrón de Uso\'?';

  @override
  String get faqReportsA4 =>
      'El Patrón de Uso desglosa tu tiempo de pantalla en segmentos de mañana, tarde, noche y noche. Esto te ayuda a entender cuándo estás más activo en tu dispositivo e identificar áreas potenciales de mejora.';

  @override
  String get faqAlertsQ1 =>
      '¿Qué tan detallados son los límites de tiempo de pantalla?';

  @override
  String get faqAlertsA1 =>
      'Puedes establecer límites generales de tiempo de pantalla diario y límites individuales por aplicación. Los límites se pueden configurar en horas y minutos, con opciones para restablecer o ajustar según sea necesario.';

  @override
  String get faqAlertsQ2 => '¿Qué opciones de notificación están disponibles?';

  @override
  String get faqAlertsA2 =>
      'La aplicación ofrece múltiples tipos de notificaciones: Alertas del sistema cuando excedes el tiempo de pantalla, Alertas frecuentes a intervalos personalizables (1, 5, 15, 30 o 60 minutos), y opciones para modo enfoque, tiempo de pantalla y notificaciones específicas de aplicaciones.';

  @override
  String get faqAlertsQ3 => '¿Puedo personalizar las alertas de límites?';

  @override
  String get faqAlertsA3 =>
      'Sí, puedes personalizar la frecuencia de alertas, activar/desactivar tipos específicos de alertas y establecer diferentes límites para el tiempo de pantalla general y aplicaciones individuales.';

  @override
  String get faqAlertsQ4 =>
      '¿Puedo establecer límites diferentes para distintas aplicaciones?';

  @override
  String get faqAlertsA4 =>
      'Sí. En la sección Aplicaciones, abre el panel de edición de cualquier aplicación y establece un límite diario propio. También puedes definir límites directamente desde la sección Alertas y Límites. Cada aplicación tiene su propio límite independiente y su propio ciclo de reinicio.';

  @override
  String get faqFocusQ1 => '¿Qué tipos de Modos de Enfoque están disponibles?';

  @override
  String get faqFocusA1 =>
      'Los modos disponibles incluyen Trabajo Profundo (sesiones de enfoque más largas), Tareas Rápidas (ráfagas cortas de trabajo) y Modo Lectura. Cada modo te ayuda a estructurar tu trabajo y tiempos de descanso de manera efectiva.';

  @override
  String get faqFocusQ2 => '¿Qué tan flexible es el Temporizador Pomodoro?';

  @override
  String get faqFocusA2 =>
      'El temporizador es altamente personalizable. Puedes ajustar la duración del trabajo, la duración del descanso corto y la duración del descanso largo. Las opciones adicionales incluyen inicio automático para las siguientes sesiones y configuración de notificaciones.';

  @override
  String get faqFocusQ3 => '¿Qué muestra el historial del Modo Enfoque?';

  @override
  String get faqFocusA3 =>
      'El historial del Modo Enfoque rastrea las sesiones de enfoque diarias, mostrando el número de sesiones por día, gráfico de tendencias, duración promedio de sesión, tiempo total de enfoque y un gráfico circular de distribución del tiempo que desglosa sesiones de trabajo, descansos cortos y descansos largos.';

  @override
  String get faqFocusQ4 =>
      '¿Puedo rastrear el progreso de mis sesiones de enfoque?';

  @override
  String get faqFocusA4 =>
      'La aplicación cuenta con una interfaz de temporizador circular con botones de reproducir/pausar, reiniciar y configuración. Puedes rastrear y gestionar fácilmente tus sesiones de enfoque con controles intuitivos.';

  @override
  String get faqSettingsQ1 =>
      '¿Qué opciones de personalización están disponibles?';

  @override
  String get faqSettingsA1 =>
      'La personalización incluye selección de tema (Sistema, Claro, Oscuro), configuración de idioma, comportamiento de inicio, controles completos de notificaciones y opciones de gestión de datos como borrar datos o restablecer configuración.';

  @override
  String get faqSettingsQ2 =>
      '¿Cómo proporciono comentarios o informo problemas?';

  @override
  String get faqSettingsA2 =>
      'En la parte inferior de la sección de Configuración, encontrarás botones para Reportar un Error, Enviar Comentarios o Contactar Soporte. Estos te redirigirán a los canales de soporte apropiados.';

  @override
  String get faqSettingsQ3 => '¿Qué sucede cuando borro mis datos?';

  @override
  String get faqSettingsA3 =>
      'Borrar datos restablecerá todas tus estadísticas de uso, historial de sesiones de enfoque y configuración personalizada. Esto es útil para empezar de nuevo o solucionar problemas.';

  @override
  String get faqSettingsQ4 => '¿Cómo reporto un error o envío comentarios?';

  @override
  String get faqSettingsA4 =>
      'Desplázate hasta el final de la sección Configuración: encontrarás botones para Reportar Error, Enviar Comentarios y Contactar con Soporte. Estos abren los enlaces correspondientes en tu navegador. También puedes abrir una incidencia directamente en el repositorio de Scolect en GitHub.';

  @override
  String get faqBrowserQ1 => '¿Qué rastrea la extensión del navegador?';

  @override
  String get faqBrowserA1 =>
      'La extensión rastrea el dominio de cada sitio web que visitas y el tiempo que pasas en él, incluido el número de visitas por dominio y por día. Todos los datos se almacenan localmente en el almacenamiento de tu navegador: nada sale de tu dispositivo.';

  @override
  String get faqBrowserQ2 =>
      '¿Cuáles son los modos de la extensión (Independiente, Solo Seguimiento, Híbrido)?';

  @override
  String get faqBrowserA2 =>
      'El modo Independiente ejecuta la extensión por sí sola, con su propio panel y sin conexión con la aplicación de escritorio. El modo Solo Seguimiento envía los datos de uso del navegador a la aplicación de escritorio de Scolect para combinarlos con el seguimiento de aplicaciones nativas, pero no se usa el panel de la extensión. El modo Híbrido hace ambas cosas: la extensión tiene su propio panel y además sincroniza los datos con la aplicación de escritorio.';

  @override
  String get faqBrowserQ3 =>
      '¿Cómo se conecta la extensión con la aplicación de escritorio?';

  @override
  String get faqBrowserA3 =>
      'La aplicación de escritorio ejecuta un servidor HTTP local en el puerto 46000 (configurable en Configuración). Cuando la extensión está en modo Solo Seguimiento o Híbrido, envía periódicamente tus datos de navegación a esa dirección. Ambas aplicaciones deben estar en ejecución en el mismo equipo. Si la aplicación de escritorio no está abierta, la extensión sigue rastreando localmente y sincronizará la próxima vez que se establezca una conexión.';

  @override
  String get faqBrowserQ4 => '¿Por qué se bloquea un sitio web?';

  @override
  String get faqBrowserA4 =>
      'Un sitio se bloquea cuando ha alcanzado su límite de tiempo diario y el bloqueo está activado para ese límite. Verás una página de bloqueo con una cuenta regresiva hasta la medianoche, cuando el límite se reinicia. Para desbloquearlo de inmediato, ve a Alertas y Límites en la aplicación de escritorio y aumenta o elimina el límite de ese sitio, o desactiva el bloqueo.';

  @override
  String get faqBrowserQ5 =>
      '¿La extensión rastrea en modo incógnito / privado?';

  @override
  String get faqBrowserA5 =>
      'No. De forma predeterminada, las extensiones de Chrome no tienen acceso a las pestañas de incógnito. Si concedes explícitamente a la extensión acceso al modo incógnito en la configuración de extensiones de Chrome, también rastreará esas pestañas, pero esto está desactivado por defecto para respetar tu privacidad.';

  @override
  String get faqBrowserQ6 =>
      '¿Dónde puedo ver los datos de uso de mis sitios web?';

  @override
  String get faqBrowserA6 =>
      'Abre el panel de la extensión haciendo clic en el icono de Scolect en la barra de herramientas del navegador y seleccionando Abrir panel, o navegando a la página de inicio de la extensión. La pestaña Sitios web muestra todos los dominios rastreados con el tiempo empleado, el número de visitas y un gráfico del historial de 7 días de cada sitio. También puedes exportar estos datos a Excel.';

  @override
  String get faqTroubleQ1 =>
      'Los datos no se muestran, error de que hive no se abre';

  @override
  String get faqTroubleA1 =>
      'El problema es conocido, la solución temporal es borrar los datos a través de configuración y si no funciona, ve a Documentos y elimina los siguientes archivos si existen - harman_screentime_app_usage_box.hive y harman_screentime_app_usage.lock, también se te sugiere actualizar la aplicación a la última versión.';

  @override
  String get faqTroubleQ2 =>
      'La aplicación se abre en cada inicio, ¿qué hacer?';

  @override
  String get faqTroubleA2 =>
      'Este es un problema conocido que ocurre en Windows 10, la solución temporal es habilitar Iniciar como Minimizado en la configuración para que se inicie minimizado.';

  @override
  String get faqTroubleQ3 =>
      'La extensión del navegador no muestra datos de sitios web';

  @override
  String get faqTroubleA3 =>
      'Asegúrate de haber visitado al menos un sitio web desde que instalaste la extensión: no hay datos históricos anteriores a la instalación. Comprueba que la extensión tenga los permisos necesarios (necesita acceso a todas las URL para medir el tiempo). Si el panel está abierto pero vacío, prueba a cerrar y volver a abrir la pestaña del panel. Si el problema continúa, intenta quitar y reinstalar la extensión.';

  @override
  String get faqTroubleQ4 =>
      'La extensión y la aplicación de escritorio no se sincronizan';

  @override
  String get faqTroubleA4 =>
      'Asegúrate de que la aplicación de escritorio esté en ejecución y de que el modo de la extensión sea Solo Seguimiento o Híbrido (no Independiente). Comprueba el número de puerto en ambos lugares: la Configuración de la aplicación de escritorio y la de la extensión deben mostrar el mismo puerto (por defecto 46000). Un firewall o antivirus puede bloquear las conexiones locales; prueba a desactivarlos temporalmente. La extensión mostrará un indicador de conexión cuando la sincronización esté activa.';

  @override
  String get usageAnalytics => 'Análisis de Uso';

  @override
  String get last7Days => 'Últimos 7 Días';

  @override
  String get lastMonth => 'Último Mes';

  @override
  String get last3Months => 'Últimos 3 Meses';

  @override
  String get lifetime => 'Todo el Tiempo';

  @override
  String get custom => 'Personalizado';

  @override
  String get loadingAnalyticsData => 'Cargando datos de análisis...';

  @override
  String get tryAgain => 'Intentar de Nuevo';

  @override
  String get failedToInitialize =>
      'Error al inicializar análisis. Por favor reinicie la aplicación.';

  @override
  String unexpectedError(String error) {
    return 'Ocurrió un error inesperado: $error. Por favor intente más tarde.';
  }

  @override
  String errorLoadingAnalytics(String error) {
    return 'Error al cargar datos de análisis: $error. Por favor verifique su conexión e intente de nuevo.';
  }

  @override
  String get customDialogTitle => 'Personalizado';

  @override
  String get dateRange => 'Rango de Fechas:';

  @override
  String get specificDate => 'Fecha Específica';

  @override
  String get startDate => 'Fecha de Inicio: ';

  @override
  String get endDate => 'Fecha de Fin: ';

  @override
  String get date => 'Fecha';

  @override
  String get cancel => 'Cancelar';

  @override
  String get apply => 'Aplicar';

  @override
  String get ok => 'Aceptar';

  @override
  String get invalidDateRange => 'Rango de Fechas Inválido';

  @override
  String get startDateBeforeEndDate =>
      'La fecha de inicio debe ser anterior o igual a la fecha de fin.';

  @override
  String get totalScreenTime => 'Tiempo de Pantalla Total';

  @override
  String get productiveTime => 'Tiempo Productivo';

  @override
  String get mostUsedApp => 'App Más Usada';

  @override
  String get focusSessions => 'Sesiones de Enfoque';

  @override
  String positiveComparison(String percent) {
    return '+$percent% vs período anterior';
  }

  @override
  String negativeComparison(String percent) {
    return '$percent% vs período anterior';
  }

  @override
  String iconLabel(String title) {
    return 'Icono de $title';
  }

  @override
  String get dailyScreenTime => 'TIEMPO DE PANTALLA DIARIO';

  @override
  String get categoryBreakdown => 'DESGLOSE POR CATEGORÍA';

  @override
  String get noDataAvailable => 'No hay datos disponibles';

  @override
  String sectionLabel(String title) {
    return 'Sección $title';
  }

  @override
  String get detailedApplicationUsage => 'Uso Detallado de Aplicaciones';

  @override
  String get searchApplications => 'Buscar aplicaciones';

  @override
  String get nameHeader => 'Nombre';

  @override
  String get categoryHeader => 'Categoría';

  @override
  String get totalTimeHeader => 'Tiempo Total';

  @override
  String get productivityHeader => 'Productividad';

  @override
  String get actionsHeader => 'Acciones';

  @override
  String sortByOption(String option) {
    return 'Ordenar por: $option';
  }

  @override
  String get sortByName => 'Nombre';

  @override
  String get sortByCategory => 'Categoría';

  @override
  String get sortByUsage => 'Uso';

  @override
  String get productive => 'Productivo';

  @override
  String get nonProductive => 'No Productivo';

  @override
  String get noApplicationsMatch =>
      'Ninguna aplicación coincide con tus criterios de búsqueda';

  @override
  String get viewDetails => 'Ver detalles';

  @override
  String get usageSummary => 'Resumen de Uso';

  @override
  String get usageOverPastWeek => 'Uso Durante la Semana Pasada';

  @override
  String get usagePatternByTimeOfDay => 'Patrón de Uso por Hora del Día';

  @override
  String get patternAnalysis => 'Análisis de Patrones';

  @override
  String get today => 'Hoy';

  @override
  String get dailyLimit => 'Límite Diario';

  @override
  String get noLimit => 'Sin límite';

  @override
  String get usageTrend => 'Tendencia de Uso';

  @override
  String get productivity => 'Productividad';

  @override
  String get increasing => 'Aumentando';

  @override
  String get decreasing => 'Disminuyendo';

  @override
  String get stable => 'Estable';

  @override
  String get avgDailyUsage => 'Uso Diario Prom.';

  @override
  String get longestSession => 'Sesión más larga';

  @override
  String get weeklyTotal => 'Total Semanal';

  @override
  String get noHistoricalData => 'No hay datos históricos disponibles';

  @override
  String get morning => 'Mañana (6-12)';

  @override
  String get afternoon => 'Tarde (12-5)';

  @override
  String get evening => 'Noche (5-9)';

  @override
  String get night => 'Madrugada (9-6)';

  @override
  String get usageInsights => 'Información de Uso';

  @override
  String get limitStatus => 'Estado del Límite';

  @override
  String get close => 'Cerrar';

  @override
  String primaryUsageTime(String appName, String timeOfDay) {
    return 'Usas principalmente $appName durante $timeOfDay.';
  }

  @override
  String significantIncrease(String percentage) {
    return 'Tu uso ha aumentado significativamente ($percentage%) en comparación con el período anterior.';
  }

  @override
  String get trendingUpward =>
      'Tu uso está tendiendo al alza en comparación con el período anterior.';

  @override
  String significantDecrease(String percentage) {
    return 'Tu uso ha disminuido significativamente ($percentage%) en comparación con el período anterior.';
  }

  @override
  String get trendingDownward =>
      'Tu uso está tendiendo a la baja en comparación con el período anterior.';

  @override
  String get consistentUsage =>
      'Tu uso ha sido consistente en comparación con el período anterior.';

  @override
  String get markedAsProductive =>
      'Esta está marcada como una aplicación productiva en tu configuración.';

  @override
  String get markedAsNonProductive =>
      'Esta está marcada como una aplicación no productiva en tu configuración.';

  @override
  String mostActiveTime(String time) {
    return 'Tu hora más activa es alrededor de las $time.';
  }

  @override
  String get noLimitSet =>
      'No se ha establecido límite de uso para esta aplicación.';

  @override
  String get limitReached =>
      'Has alcanzado tu límite diario para esta aplicación.';

  @override
  String aboutToReachLimit(String remainingTime) {
    return 'Estás a punto de alcanzar tu límite diario con solo $remainingTime restante.';
  }

  @override
  String percentOfLimitUsed(int percent, String remainingTime) {
    return 'Has usado el $percent% de tu límite diario con $remainingTime restante.';
  }

  @override
  String remainingTime(String time) {
    return 'Te quedan $time de tu límite diario.';
  }

  @override
  String get todayChart => 'Hoy';

  @override
  String hourPeriodAM(int hour) {
    return '$hour AM';
  }

  @override
  String hourPeriodPM(int hour) {
    return '$hour PM';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String durationMinutesOnly(int minutes) {
    return '${minutes}m';
  }

  @override
  String get alertsLimitsTitle => 'Alertas y Límites';

  @override
  String get notificationsSettings => 'Configuración de Notificaciones';

  @override
  String get overallScreenTimeLimit => 'Límite General de Tiempo de Pantalla';

  @override
  String get applicationLimits => 'Límites de Aplicaciones';

  @override
  String get popupAlerts => 'Alertas Emergentes';

  @override
  String get frequentAlerts => 'Alertas Frecuentes';

  @override
  String get soundAlerts => 'Alertas de Sonido';

  @override
  String get systemAlerts => 'Alertas del Sistema';

  @override
  String get dailyTotalLimit => 'Límite Diario Total: ';

  @override
  String get hours => 'Horas';

  @override
  String get minutes => 'Minutos';

  @override
  String get currentUsage => 'Uso Actual: ';

  @override
  String get tableName => 'Nombre';

  @override
  String get tableCategory => 'Categoría';

  @override
  String get tableDailyLimit => 'Límite Diario';

  @override
  String get tableCurrentUsage => 'Uso Actual';

  @override
  String get tableStatus => 'Estado';

  @override
  String get tableActions => 'Acciones';

  @override
  String get addLimit => 'Agregar Límite';

  @override
  String get noApplicationsToDisplay => 'No hay aplicaciones para mostrar';

  @override
  String get statusActive => 'Activo';

  @override
  String get statusOff => 'Desactivado';

  @override
  String get durationNone => 'Ninguno';

  @override
  String get addApplicationLimit => 'Agregar Límite de Aplicación';

  @override
  String get selectApplication => 'Seleccionar Aplicación';

  @override
  String get selectApplicationPlaceholder => 'Selecciona una aplicación';

  @override
  String get enableLimit => 'Habilitar Límite: ';

  @override
  String editLimitTitle(String appName) {
    return 'Editar Límite: $appName';
  }

  @override
  String failedToLoadData(String error) {
    return 'Error al cargar datos: $error';
  }

  @override
  String get resetSettingsTitle => '¿Restablecer Configuración?';

  @override
  String get resetSettingsContent =>
      'Si restableces la configuración, no podrás recuperarla. ¿Deseas restablecerla?';

  @override
  String get resetAll => 'Restablecer Todo';

  @override
  String get refresh => 'Actualizar';

  @override
  String get save => 'Guardar';

  @override
  String get add => 'Agregar';

  @override
  String get error => 'Error';

  @override
  String get retry => 'Reintentar';

  @override
  String get applicationsTitle => 'Aplicaciones';

  @override
  String get searchApplication => 'Buscar Aplicación';

  @override
  String get tracking => 'En seguimiento';

  @override
  String get hiddenVisible => 'Oculto/Visible';

  @override
  String get selectCategory => 'Seleccionar una Categoría';

  @override
  String get allCategories => 'Todas';

  @override
  String get tableScreenTime => 'Tiempo de Pantalla';

  @override
  String get tableTracking => 'Seguimiento';

  @override
  String get tableHidden => 'Oculto';

  @override
  String get tableEdit => 'Editar';

  @override
  String editAppTitle(String appName) {
    return 'Editar $appName';
  }

  @override
  String get categorySection => 'Categoría';

  @override
  String get customCategory => 'Personalizada';

  @override
  String get customCategoryPlaceholder =>
      'Ingresa nombre de categoría personalizada';

  @override
  String get uncategorized => 'Sin Categoría';

  @override
  String get isProductive => 'Es Productiva';

  @override
  String get trackUsage => 'Rastrear Uso';

  @override
  String get visibleInReports => 'Visible en Informes';

  @override
  String get timeLimitsSection => 'Límites de Tiempo';

  @override
  String get enableDailyLimit => 'Habilitar Límite Diario';

  @override
  String get setDailyTimeLimit => 'Establecer límite de tiempo diario:';

  @override
  String get saveChanges => 'Guardar Cambios';

  @override
  String errorLoadingData(String error) {
    return 'Error al cargar datos del resumen: $error';
  }

  @override
  String get focusModeTitle => 'Modo Enfoque';

  @override
  String get historySection => 'Historial';

  @override
  String get trendsSection => 'Tendencias';

  @override
  String get timeDistributionSection => 'Distribución del Tiempo';

  @override
  String get sessionHistorySection => 'Historial de Sesiones';

  @override
  String get workSession => 'Sesión de Trabajo';

  @override
  String get shortBreak => 'Descanso Corto';

  @override
  String get longBreak => 'Descanso Largo';

  @override
  String get dateHeader => 'Fecha';

  @override
  String get durationHeader => 'Duración';

  @override
  String get monday => 'Lunes';

  @override
  String get tuesday => 'Martes';

  @override
  String get wednesday => 'Miércoles';

  @override
  String get thursday => 'Jueves';

  @override
  String get friday => 'Viernes';

  @override
  String get saturday => 'Sábado';

  @override
  String get sunday => 'Domingo';

  @override
  String get focusModeSettingsTitle => 'Configuración del Modo Enfoque';

  @override
  String get modeCustom => 'Personalizado';

  @override
  String get modeDeepWork => 'Trabajo Profundo (60 min)';

  @override
  String get modeQuickTasks => 'Tareas Rápidas (25 min)';

  @override
  String get modeReading => 'Lectura (45 min)';

  @override
  String workDurationLabel(int minutes) {
    return 'Duración del Trabajo: $minutes min';
  }

  @override
  String shortBreakLabel(int minutes) {
    return 'Descanso Corto';
  }

  @override
  String longBreakLabel(int minutes) {
    return 'Descanso Largo';
  }

  @override
  String get autoStartNextSession =>
      'Iniciar automáticamente la siguiente sesión';

  @override
  String get blockDistractions =>
      'Bloquear distracciones durante el modo enfoque';

  @override
  String get enableNotifications => 'Habilitar notificaciones';

  @override
  String get saved => 'Guardado';

  @override
  String errorLoadingFocusModeData(String error) {
    return 'Error al cargar datos del modo enfoque: $error';
  }

  @override
  String get overviewTitle => 'Resumen de Hoy';

  @override
  String get startFocusMode => 'Iniciar Modo Enfoque';

  @override
  String get loadingProductivityData =>
      'Cargando tus datos de productividad...';

  @override
  String get noActivityDataAvailable =>
      'Aún no hay datos de actividad disponibles';

  @override
  String get startUsingApplications =>
      'Comienza a usar tus aplicaciones para rastrear el tiempo de pantalla y la productividad.';

  @override
  String get refreshData => 'Actualizar Datos';

  @override
  String get topApplications => 'Aplicaciones Principales';

  @override
  String get noAppUsageDataAvailable =>
      'Aún no hay datos de uso de aplicaciones disponibles';

  @override
  String get noApplicationDataAvailable =>
      'No hay datos de aplicaciones disponibles';

  @override
  String get noCategoryDataAvailable =>
      'No hay datos de categorías disponibles';

  @override
  String get noApplicationLimitsSet =>
      'No se han establecido límites de aplicaciones';

  @override
  String get screenLabel => 'Tiempo de';

  @override
  String get timeLabel => 'Pantalla';

  @override
  String get productiveLabel => 'Puntuación';

  @override
  String get scoreLabel => 'Productiva';

  @override
  String get defaultNone => 'Ninguno';

  @override
  String get defaultTime => '0h 0m';

  @override
  String get defaultCount => '0';

  @override
  String get unknownApp => 'Desconocido';

  @override
  String get settingsTitle => 'Configuración';

  @override
  String get generalSection => 'General';

  @override
  String get notificationsSection => 'Notificaciones';

  @override
  String get dataSection => 'Datos';

  @override
  String get versionSection => 'Versión';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageDescription => 'Idioma de la aplicación';

  @override
  String get startupBehaviourTitle => 'Comportamiento de Inicio';

  @override
  String get startupBehaviourDescription => 'Iniciar con el sistema operativo';

  @override
  String get launchMinimizedTitle => 'Iniciar Minimizado';

  @override
  String get launchMinimizedDescription =>
      'Iniciar la aplicación en la Bandeja del Sistema (Recomendado para Windows 10)';

  @override
  String get browserExtensionTitle => 'Extensión de Navegador';

  @override
  String get browserExtensionDescription =>
      'Permite que la extensión de navegador de Scolect se conecte y sincronice los datos de uso de sitios web';

  @override
  String get crashReportingTitle => 'Informes de fallos';

  @override
  String get crashReportingDescription =>
      'Envía informes de fallos anónimos para ayudar a mejorar Scolect. No incluye datos personales ni historial de uso.';

  @override
  String get notificationsTitle => 'Notificaciones';

  @override
  String get notificationsAllDescription =>
      'Todas las notificaciones de la aplicación';

  @override
  String get focusModeNotificationsTitle => 'Modo Enfoque';

  @override
  String get focusModeNotificationsDescription =>
      'Todas las notificaciones del modo enfoque';

  @override
  String get screenTimeNotificationsTitle => 'Tiempo de Pantalla';

  @override
  String get screenTimeNotificationsDescription =>
      'Todas las notificaciones de restricción de tiempo de pantalla';

  @override
  String get appScreenTimeNotificationsTitle =>
      'Tiempo de Pantalla por Aplicación';

  @override
  String get appScreenTimeNotificationsDescription =>
      'Todas las notificaciones de restricción de tiempo de pantalla por aplicación';

  @override
  String get frequentAlertsTitle => 'Intervalo de Alertas Frecuentes';

  @override
  String get frequentAlertsDescription =>
      'Establecer intervalo para notificaciones frecuentes (minutos)';

  @override
  String get clearDataTitle => 'Borrar Datos';

  @override
  String get clearDataDescription =>
      'Borrar todo el historial y otros datos relacionados';

  @override
  String get resetSettingsTitle2 => 'Restablecer Configuración';

  @override
  String get resetSettingsDescription => 'Restablecer toda la configuración';

  @override
  String get versionTitle => 'Versión';

  @override
  String get versionDescription => 'Versión actual de la aplicación';

  @override
  String get contactButton => 'Contacto';

  @override
  String get reportBugButton => 'Reportar Error';

  @override
  String get submitFeedbackButton => 'Enviar Comentarios';

  @override
  String get githubButton => 'Github';

  @override
  String get clearDataDialogTitle => '¿Borrar Datos?';

  @override
  String get clearDataDialogContent =>
      'Esto borrará todo el historial y datos relacionados. No podrás recuperarlos. ¿Deseas continuar?';

  @override
  String get clearDataButtonLabel => 'Borrar Datos';

  @override
  String get resetSettingsDialogTitle => '¿Restablecer Configuración?';

  @override
  String get resetSettingsDialogContent =>
      'Esto restablecerá toda la configuración a sus valores predeterminados. ¿Deseas continuar?';

  @override
  String get resetButtonLabel => 'Restablecer';

  @override
  String get cancelButton => 'Cancelar';

  @override
  String couldNotLaunchUrl(String url) {
    return 'No se pudo abrir $url';
  }

  @override
  String errorMessage(String message) {
    return 'Error: $message';
  }

  @override
  String get chart_focusTrends => 'Tendencias de Enfoque';

  @override
  String get chart_sessionCount => 'Cantidad de Sesiones';

  @override
  String get chart_avgDuration => 'Duración Prom.';

  @override
  String get chart_totalFocus => 'Enfoque Total';

  @override
  String get chart_yAxis_sessions => 'Sesiones';

  @override
  String get chart_yAxis_minutes => 'Minutos';

  @override
  String get chart_yAxis_value => 'Valor';

  @override
  String get chart_monthOverMonthChange => 'Cambio mes a mes: ';

  @override
  String get chart_customRange => 'Rango Personalizado';

  @override
  String get day_monday => 'Lunes';

  @override
  String get day_mondayShort => 'Lun';

  @override
  String get day_mondayAbbr => 'Lu';

  @override
  String get day_tuesday => 'Martes';

  @override
  String get day_tuesdayShort => 'Mar';

  @override
  String get day_tuesdayAbbr => 'Ma';

  @override
  String get day_wednesday => 'Miércoles';

  @override
  String get day_wednesdayShort => 'Mié';

  @override
  String get day_wednesdayAbbr => 'Mi';

  @override
  String get day_thursday => 'Jueves';

  @override
  String get day_thursdayShort => 'Jue';

  @override
  String get day_thursdayAbbr => 'Ju';

  @override
  String get day_friday => 'Viernes';

  @override
  String get day_fridayShort => 'Vie';

  @override
  String get day_fridayAbbr => 'Vi';

  @override
  String get day_saturday => 'Sábado';

  @override
  String get day_saturdayShort => 'Sáb';

  @override
  String get day_saturdayAbbr => 'Sá';

  @override
  String get day_sunday => 'Domingo';

  @override
  String get day_sundayShort => 'Dom';

  @override
  String get day_sundayAbbr => 'Do';

  @override
  String time_hours(int count) {
    return '${count}h';
  }

  @override
  String time_hoursMinutes(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String time_minutesFormat(String count) {
    return '$count min';
  }

  @override
  String tooltip_dateScreenTime(String date, int hours, int minutes) {
    return '$date: ${hours}h ${minutes}m';
  }

  @override
  String tooltip_hoursFormat(String count) {
    return '$count horas';
  }

  @override
  String get month_january => 'Enero';

  @override
  String get month_januaryShort => 'Ene';

  @override
  String get month_february => 'Febrero';

  @override
  String get month_februaryShort => 'Feb';

  @override
  String get month_march => 'Marzo';

  @override
  String get month_marchShort => 'Mar';

  @override
  String get month_april => 'Abril';

  @override
  String get month_aprilShort => 'Abr';

  @override
  String get month_may => 'Mayo';

  @override
  String get month_mayShort => 'May';

  @override
  String get month_june => 'Junio';

  @override
  String get month_juneShort => 'Jun';

  @override
  String get month_july => 'Julio';

  @override
  String get month_julyShort => 'Jul';

  @override
  String get month_august => 'Agosto';

  @override
  String get month_augustShort => 'Ago';

  @override
  String get month_september => 'Septiembre';

  @override
  String get month_septemberShort => 'Sep';

  @override
  String get month_october => 'Octubre';

  @override
  String get month_octoberShort => 'Oct';

  @override
  String get month_november => 'Noviembre';

  @override
  String get month_novemberShort => 'Nov';

  @override
  String get month_december => 'Diciembre';

  @override
  String get month_decemberShort => 'Dic';

  @override
  String get categoryAll => 'Todas';

  @override
  String get categoryProductivity => 'Productividad';

  @override
  String get categoryDevelopment => 'Desarrollo';

  @override
  String get categorySocialMedia => 'Redes Sociales';

  @override
  String get categoryEntertainment => 'Entretenimiento';

  @override
  String get categoryGaming => 'Juegos';

  @override
  String get categoryCommunication => 'Comunicación';

  @override
  String get categoryWebBrowsing => 'Navegación Web';

  @override
  String get categoryCreative => 'Creatividad';

  @override
  String get categoryEducation => 'Educación';

  @override
  String get categoryUtility => 'Utilidades';

  @override
  String get categoryUncategorized => 'Sin Categoría';

  @override
  String get categoryNews => 'Noticias';

  @override
  String get categoryShopping => 'Compras';

  @override
  String get categoryFinance => 'Finanzas';

  @override
  String get categoryHealthFitness => 'Salud y forma física';

  @override
  String get categoryTravel => 'Viajes';

  @override
  String get categoryMusic => 'Música';

  @override
  String get categorySports => 'Deportes';

  @override
  String get categoryFoodDrink => 'Comida y bebida';

  @override
  String get categoryReference => 'Referencia';

  @override
  String get categorySearch => 'Búsqueda';

  @override
  String get categorySecurity => 'Seguridad';

  @override
  String get categoryAITools => 'Herramientas de IA';

  @override
  String get categoryBusiness => 'Negocios';

  @override
  String get categoryAdult => 'Adultos';

  @override
  String get categoryDating => 'Citas';

  @override
  String get categoryGambling => 'Apuestas';

  @override
  String get categoryBlogsPublishing => 'Blogs y publicaciones';

  @override
  String get categoryJobsCareers => 'Empleo y carrera';

  @override
  String get categoryGovernment => 'Gobierno';

  @override
  String get categoryBooksReading => 'Libros y lectura';

  @override
  String get categorySystem => 'Sistema';

  @override
  String get categoryLifestyle => 'Estilo de vida';

  @override
  String get categoryRealEstate => 'Bienes raíces';

  @override
  String get categoryPhotography => 'Fotografía';

  @override
  String get appMicrosoftWord => 'Microsoft Word';

  @override
  String get appExcel => 'Excel';

  @override
  String get appPowerPoint => 'PowerPoint';

  @override
  String get appGoogleDocs => 'Google Docs';

  @override
  String get appNotion => 'Notion';

  @override
  String get appEvernote => 'Evernote';

  @override
  String get appTrello => 'Trello';

  @override
  String get appAsana => 'Asana';

  @override
  String get appSlack => 'Slack';

  @override
  String get appMicrosoftTeams => 'Microsoft Teams';

  @override
  String get appZoom => 'Zoom';

  @override
  String get appGoogleCalendar => 'Google Calendar';

  @override
  String get appAppleCalendar => 'Calendario';

  @override
  String get appVisualStudioCode => 'Visual Studio Code';

  @override
  String get appTerminal => 'Terminal';

  @override
  String get appCommandPrompt => 'Símbolo del Sistema';

  @override
  String get appChrome => 'Chrome';

  @override
  String get appFirefox => 'Firefox';

  @override
  String get appSafari => 'Safari';

  @override
  String get appEdge => 'Edge';

  @override
  String get appOpera => 'Opera';

  @override
  String get appBrave => 'Brave';

  @override
  String get appNetflix => 'Netflix';

  @override
  String get appYouTube => 'YouTube';

  @override
  String get appSpotify => 'Spotify';

  @override
  String get appAppleMusic => 'Apple Music';

  @override
  String get appCalculator => 'Calculadora';

  @override
  String get appNotes => 'Notas';

  @override
  String get appSystemPreferences => 'Preferencias del Sistema';

  @override
  String get appTaskManager => 'Administrador de Tareas';

  @override
  String get appFileExplorer => 'Explorador de Archivos';

  @override
  String get appDropbox => 'Dropbox';

  @override
  String get appGoogleDrive => 'Google Drive';

  @override
  String get loadingApplication => 'Cargando la aplicación...';

  @override
  String get loadingData => 'Cargando datos...';

  @override
  String get reportsError => 'Error';

  @override
  String get reportsRetry => 'Reintentar';

  @override
  String get backupRestoreSection => 'Copia de seguridad y restauración';

  @override
  String get backupRestoreTitle => 'Copia de seguridad y restauración';

  @override
  String get exportDataTitle => 'Exportar datos';

  @override
  String get exportDataDescription =>
      'Crear una copia de seguridad de todos tus datos';

  @override
  String get importDataTitle => 'Importar datos';

  @override
  String get importDataDescription =>
      'Restaurar desde un archivo de copia de seguridad';

  @override
  String get exportButton => 'Exportar';

  @override
  String get importButton => 'Importar';

  @override
  String get closeButton => 'Cerrar';

  @override
  String get noButton => 'No';

  @override
  String get shareButton => 'Compartir';

  @override
  String get exportStarting => 'Iniciando exportación...';

  @override
  String get exportSuccessful => 'Exportación Exitosa';

  @override
  String get exportFailed => 'Exportación Fallida';

  @override
  String get exportComplete => 'Exportación completada';

  @override
  String get shareFailed => 'Error al compartir el archivo';

  @override
  String get shareBackupQuestion =>
      '¿Te gustaría compartir el archivo de copia de seguridad?';

  @override
  String get importStarting => 'Iniciando importación...';

  @override
  String get importSuccessful => '¡Importación exitosa!';

  @override
  String get importFailed => 'Error en la importación';

  @override
  String get importOptionsTitle => 'Opciones de importación';

  @override
  String get importOptionsQuestion => '¿Cómo te gustaría importar los datos?';

  @override
  String get replaceModeTitle => 'Reemplazar';

  @override
  String get replaceModeDescription => 'Reemplazar todos los datos existentes';

  @override
  String get mergeModeTitle => 'Fusionar';

  @override
  String get mergeModeDescription => 'Combinar con los datos existentes';

  @override
  String get appendModeTitle => 'Añadir';

  @override
  String get appendModeDescription => 'Solo agregar nuevos registros';

  @override
  String get warningTitle => '⚠️ Advertencia';

  @override
  String get replaceWarningMessage =>
      'Esto reemplazará TODOS tus datos existentes. ¿Estás seguro de que deseas continuar?';

  @override
  String get replaceAllButton => 'Reemplazar todo';

  @override
  String get fileLabel => 'Archivo';

  @override
  String get sizeLabel => 'Tamaño';

  @override
  String get recordsLabel => 'Registros';

  @override
  String get usageRecordsLabel => 'Registros de uso';

  @override
  String get focusSessionsLabel => 'Sesiones de concentración';

  @override
  String get appMetadataLabel => 'Metadatos de la aplicación';

  @override
  String get updatedLabel => 'Actualizado';

  @override
  String get skippedLabel => 'Omitido';

  @override
  String get activityTrackingSection => 'Seguimiento de Actividad';

  @override
  String get idleDetectionTitle => 'Detección de inactividad';

  @override
  String get idleDetectionDescription =>
      'Dejar de rastrear cuando esté inactivo';

  @override
  String get keepActiveDuringMediaTitle =>
      'Mantener activo durante reproducción de multimedia';

  @override
  String get keepActiveDuringMediaDescription =>
      'Ignorar la pausa por inactividad mientras se reproduce video o audio (p. ej. YouTube, Netflix)';

  @override
  String get pauseOnWindowBlurTitle => 'Pausar al perder el foco de la ventana';

  @override
  String get pauseOnWindowBlurDescription =>
      'Pausar el seguimiento cuando la ventana del navegador pierde el foco';

  @override
  String get ignoreWindowBlurOnMediaTitle =>
      'Ignorar desenfoque de ventana durante multimedia';

  @override
  String get ignoreWindowBlurOnMediaDescription =>
      'Mantener el seguimiento activo al cambiar de pantalla mientras se reproduce video o audio';

  @override
  String get pauseOnTabUnfocusTitle =>
      'Pausar al cambiar o desenfocar la pestaña';

  @override
  String get pauseOnTabUnfocusDescription =>
      'Pausar el seguimiento cuando la pestaña esté inactiva o en segundo plano';

  @override
  String get idleTimeoutTitle => 'Tiempo de espera de inactividad';

  @override
  String idleTimeoutDescription(String timeout) {
    return 'Tiempo antes de considerarte inactivo ($timeout)';
  }

  @override
  String get advancedWarning =>
      'Las funciones avanzadas pueden aumentar el uso de recursos. Habilitar solo si es necesario.';

  @override
  String get monitorAudioTitle => 'Monitorear Audio del Sistema';

  @override
  String get monitorAudioDescription =>
      'Detectar actividad por reproducción de audio';

  @override
  String get audioSensitivityTitle => 'Sensibilidad de Audio';

  @override
  String audioSensitivityDescription(String value) {
    return 'Umbral de detección ($value)';
  }

  @override
  String get monitorControllersTitle => 'Monitorear Controladores de Juego';

  @override
  String get monitorControllersDescription =>
      'Detectar controladores Xbox/XInput';

  @override
  String get monitorHIDTitle => 'Monitorear Dispositivos HID';

  @override
  String get monitorHIDDescription =>
      'Detectar volantes, tabletas, dispositivos personalizados';

  @override
  String get setIdleTimeoutTitle => 'Establecer Tiempo de Inactividad';

  @override
  String get idleTimeoutDialogDescription =>
      'Elige cuánto tiempo esperar antes de considerarte inactivo:';

  @override
  String get seconds30 => '30 segundos';

  @override
  String get minute1 => '1 minuto';

  @override
  String get minutes2 => '2 minutos';

  @override
  String get minutes5 => '5 minutos';

  @override
  String get minutes10 => '10 minutos';

  @override
  String get customOption => 'Personalizado';

  @override
  String get customDurationTitle => 'Duración Personalizada';

  @override
  String get minutesLabel => 'Minutos';

  @override
  String get secondsLabel => 'Segundos';

  @override
  String get minAbbreviation => 'min';

  @override
  String get secAbbreviation => 'seg';

  @override
  String totalLabel(String duration) {
    return 'Total: $duration';
  }

  @override
  String minimumError(String value) {
    return 'El mínimo es $value';
  }

  @override
  String maximumError(String value) {
    return 'El máximo es $value';
  }

  @override
  String rangeInfo(String min, String max) {
    return 'Rango: $min - $max';
  }

  @override
  String get saveButton => 'Guardar';

  @override
  String timeFormatSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get timeFormatMinute => '1 min';

  @override
  String timeFormatMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String timeFormatMinutesSeconds(int minutes, int seconds) {
    return '$minutes min ${seconds}s';
  }

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeDescription => 'Tema de color de la aplicación';

  @override
  String get voiceGenderTitle => 'Género de voz';

  @override
  String get voiceGenderDescription =>
      'Elige el género de voz para las notificaciones del temporizador';

  @override
  String get voiceGenderMale => 'Masculino';

  @override
  String get voiceGenderFemale => 'Femenino';

  @override
  String get alertsLimitsSubtitle =>
      'Gestiona tus límites de tiempo de pantalla y notificaciones';

  @override
  String get applicationsSubtitle => 'Gestiona tus aplicaciones rastreadas';

  @override
  String applicationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplicaciones',
      one: '1 aplicación',
    );
    return '$_temp0';
  }

  @override
  String get noApplicationsFound => 'No se encontraron aplicaciones';

  @override
  String get tryAdjustingFilters => 'Intenta ajustar tus filtros';

  @override
  String get configureAppSettings => 'Configurar ajustes de la aplicación';

  @override
  String get behaviorSection => 'Comportamiento';

  @override
  String helpSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count preguntas en 7 categorías',
      one: '1 pregunta en 7 categorías',
    );
    return '$_temp0';
  }

  @override
  String get searchForHelp => 'Buscar ayuda...';

  @override
  String get quickNavGeneral => 'General';

  @override
  String get quickNavApps => 'Aplicaciones';

  @override
  String get quickNavReports => 'Informes';

  @override
  String get quickNavFocus => 'Enfoque';

  @override
  String get noResultsFound => 'No se encontraron resultados';

  @override
  String get tryDifferentKeywords =>
      'Intenta buscar con diferentes palabras clave';

  @override
  String get clearSearch => 'Limpiar Búsqueda';

  @override
  String get greetingMorning =>
      '¡Buenos días! Aquí está tu resumen de actividad.';

  @override
  String get greetingAfternoon =>
      '¡Buenas tardes! Aquí está tu resumen de actividad.';

  @override
  String get greetingEvening =>
      '¡Buenas noches! Aquí está tu resumen de actividad.';

  @override
  String get screenTimeProgress => 'Tiempo de\nPantalla';

  @override
  String get productiveScoreProgress => 'Puntuación\nProductiva';

  @override
  String get focusModeSubtitle => 'Mantén el enfoque, sé productivo';

  @override
  String get thisWeek => 'Esta semana';

  @override
  String get sessions => 'Sesiones';

  @override
  String get totalTime => 'Tiempo total';

  @override
  String get avgLength => 'Duración Media';

  @override
  String get focusTime => 'Tiempo de Enfoque';

  @override
  String get paused => 'Pausado';

  @override
  String get shortBreakStatus => 'Descanso Corto';

  @override
  String get longBreakStatus => 'Descanso Largo';

  @override
  String get readyToFocus => 'Listo para Enfocar';

  @override
  String get focus => 'Enfoque';

  @override
  String get restartSession => 'Reiniciar Sesión';

  @override
  String get skipToNext => 'Saltar al Siguiente';

  @override
  String get settings => 'Configuración';

  @override
  String sessionsCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesiones completadas',
      one: '1 sesión completada',
    );
    return '$_temp0';
  }

  @override
  String get focusModePreset => 'Preset de Modo de Enfoque';

  @override
  String get focusDuration => 'Duración de Enfoque';

  @override
  String minutesFormat(int minutes) {
    return '$minutes min';
  }

  @override
  String get shortBreakDuration => 'Descanso Corto';

  @override
  String get longBreakDuration => 'Descanso Largo';

  @override
  String get enableSounds => 'Activar Sonidos';

  @override
  String get focus_mode_this_week => 'Esta Semana';

  @override
  String get focus_mode_best_day => 'Mejor Día';

  @override
  String focus_mode_sessions_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesiones',
      one: '1 sesión',
      zero: '0 sesiones',
    );
    return '$_temp0';
  }

  @override
  String get focus_mode_no_data_yet => 'Sin datos aún';

  @override
  String get chart_current => 'Actual';

  @override
  String get chart_previous => 'Anterior';

  @override
  String get permission_error => 'Error de Permiso';

  @override
  String get notification_permission_denied =>
      'Permiso de Notificación Denegado';

  @override
  String get notification_permission_denied_message =>
      'ScreenTime necesita permiso de notificación para enviarle alertas y recordatorios.\n\n¿Desea abrir la Configuración del Sistema para habilitar las notificaciones?';

  @override
  String get notification_permission_denied_hint =>
      'Abra la Configuración del Sistema para habilitar las notificaciones de ScreenTime.';

  @override
  String get notification_permission_required =>
      'Permiso de Notificación Requerido';

  @override
  String get notification_permission_required_message =>
      'ScreenTime necesita permiso para enviarle notificaciones.';

  @override
  String get open_settings => 'Abrir Configuración';

  @override
  String get allow_notifications => 'Permitir Notificaciones';

  @override
  String get permission_allowed => 'Permitido';

  @override
  String get permission_denied => 'Denegado';

  @override
  String get permission_not_set => 'No Configurado';

  @override
  String get on => 'Activado';

  @override
  String get off => 'Desactivado';

  @override
  String get enable_notification_permission_hint =>
      'Habilite el permiso de notificación para recibir alertas';

  @override
  String minutes_format(int minutes) {
    return '$minutes min';
  }

  @override
  String get chart_average => 'Promedio';

  @override
  String get chart_peak => 'Pico';

  @override
  String get chart_lowest => 'Más bajo';

  @override
  String get active => 'Activo';

  @override
  String get disabled => 'Deshabilitado';

  @override
  String get advanced_options => 'Opciones Avanzadas';

  @override
  String get sync_ready => 'Sincronización Lista';

  @override
  String get success => 'Éxito';

  @override
  String get destructive_badge => 'Destructivo';

  @override
  String get recommended_badge => 'Recomendado';

  @override
  String get safe_badge => 'Seguro';

  @override
  String get overview => 'Resumen';

  @override
  String get patterns => 'Patrones';

  @override
  String get apps => 'Aplicaciones';

  @override
  String get sortAscending => 'Ordenar Ascendente';

  @override
  String get sortDescending => 'Ordenar Descendente';

  @override
  String applicationsShowing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplicaciones mostrando',
      one: '1 aplicación mostrando',
      zero: '0 aplicaciones mostrando',
    );
    return '$_temp0';
  }

  @override
  String valueLabel(String value) {
    return 'Valor: $value';
  }

  @override
  String appsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplicaciones',
      one: '1 aplicación',
      zero: '0 aplicaciones',
    );
    return '$_temp0';
  }

  @override
  String categoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count categorías',
      one: '1 categoría',
      zero: '0 categorías',
    );
    return '$_temp0';
  }

  @override
  String get systemNotificationsDisabled =>
      'Las notificaciones del sistema están deshabilitadas. Habilítalas en Configuración del sistema para las alertas de enfoque.';

  @override
  String get openSystemSettings => 'Abrir Configuración del Sistema';

  @override
  String get appNotificationsDisabled =>
      'Las notificaciones están deshabilitadas en la configuración de la aplicación. Habilítalas para recibir alertas de enfoque.';

  @override
  String get goToSettings => 'Ir a Configuración';

  @override
  String get focusModeNotificationsDisabled =>
      'Las notificaciones del modo de enfoque están deshabilitadas. Habilítalas para recibir alertas de sesión.';

  @override
  String get notificationsDisabled => 'Notificaciones Deshabilitadas';

  @override
  String get dontShowAgain => 'No volver a mostrar';

  @override
  String get systemSettingsRequired => 'Configuración del Sistema Requerida';

  @override
  String get notificationsDisabledSystemLevel =>
      'Las notificaciones están deshabilitadas a nivel del sistema. Para habilitar:';

  @override
  String get step1OpenSystemSettings =>
      '1. Abrir Configuración del Sistema (Preferencias del Sistema)';

  @override
  String get step2GoToNotifications => '2. Ir a Notificaciones';

  @override
  String get step3FindApp => '3. Buscar y seleccionar Scolect';

  @override
  String get step4EnableNotifications =>
      '4. Habilitar \"Permitir notificaciones\"';

  @override
  String get returnToAppMessage =>
      'Luego regresa a esta aplicación y las notificaciones funcionarán.';

  @override
  String get gotIt => 'Entendido';

  @override
  String get noSessionsYet => 'Aún no hay sesiones';

  @override
  String applicationsTracked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplicaciones rastreadas',
      one: '1 aplicación rastreada',
      zero: '0 aplicaciones rastreadas',
    );
    return '$_temp0';
  }

  @override
  String get applicationHeader => 'Aplicación';

  @override
  String get currentUsageHeader => 'Uso Actual';

  @override
  String get dailyLimitHeader => 'Límite Diario';

  @override
  String get edit => 'Editar';

  @override
  String get showPopupNotifications => 'Mostrar notificaciones emergentes';

  @override
  String get moreFrequentReminders => 'Recordatorios más frecuentes';

  @override
  String get playSoundWithAlerts => 'Reproducir sonido con alertas';

  @override
  String get systemTrayNotifications =>
      'Notificaciones en la bandeja del sistema';

  @override
  String screenTimeUsed(String current, String limit) {
    return '$current / $limit usado';
  }

  @override
  String get todaysScreenTime => 'Tiempo de Pantalla de Hoy';

  @override
  String get activeLimits => 'Límites Activos';

  @override
  String get nearLimit => 'Cerca del Límite';

  @override
  String get colorPickerSpectrum => 'Espectro';

  @override
  String get colorPickerPresets => 'Preajustes';

  @override
  String get colorPickerSliders => 'Deslizadores';

  @override
  String get colorPickerBasicColors => 'Colores Básicos';

  @override
  String get colorPickerExtendedPalette => 'Paleta Extendida';

  @override
  String get colorPickerRed => 'Rojo';

  @override
  String get colorPickerGreen => 'Verde';

  @override
  String get colorPickerBlue => 'Azul';

  @override
  String get colorPickerHue => 'Matiz';

  @override
  String get colorPickerSaturation => 'Saturación';

  @override
  String get colorPickerBrightness => 'Brillo';

  @override
  String get colorPickerHexColor => 'Color Hexadecimal';

  @override
  String get colorPickerHexPlaceholder => 'RRGGBB';

  @override
  String get colorPickerRGB => 'RGB';

  @override
  String get select => 'Seleccionar';

  @override
  String get themeCustomization => 'Personalización de Tema';

  @override
  String get chooseThemePreset => 'Elegir un Tema Predefinido';

  @override
  String get yourCustomThemes => 'Tus Temas Personalizados';

  @override
  String get createCustomTheme => 'Crear Tema Personalizado';

  @override
  String get designOwnColorScheme => 'Diseña tu propio esquema de colores';

  @override
  String get newTheme => 'Nuevo Tema';

  @override
  String get editCurrentTheme => 'Editar Tema Actual';

  @override
  String customizeColorsFor(String themeName) {
    return 'Personalizar colores para $themeName';
  }

  @override
  String customThemeNumber(int number) {
    return 'Tema Personalizado $number';
  }

  @override
  String get deleteCustomTheme => 'Eliminar Tema Personalizado';

  @override
  String confirmDeleteTheme(String themeName) {
    return '¿Estás seguro de que quieres eliminar \"$themeName\"?';
  }

  @override
  String get delete => 'Eliminar';

  @override
  String get customizeTheme => 'Personalizar Tema';

  @override
  String get preview => 'Vista Previa';

  @override
  String get themeName => 'Nombre del Tema';

  @override
  String get brandColors => 'Colores de Marca';

  @override
  String get lightTheme => 'Tema Claro';

  @override
  String get darkTheme => 'Tema Oscuro';

  @override
  String get reset => 'Restablecer';

  @override
  String get saveTheme => 'Guardar Tema';

  @override
  String get customTheme => 'Tema Personalizado';

  @override
  String get primaryColors => 'Colores Primarios';

  @override
  String get primaryColorsDesc =>
      'Colores de acento principales utilizados en toda la aplicación';

  @override
  String get primaryAccent => 'Acento Primario';

  @override
  String get primaryAccentDesc => 'Color principal de marca, botones, enlaces';

  @override
  String get secondaryAccent => 'Acento Secundario';

  @override
  String get secondaryAccentDesc => 'Acento complementario para degradados';

  @override
  String get semanticColors => 'Colores Semánticos';

  @override
  String get semanticColorsDesc =>
      'Colores que transmiten significado y estado';

  @override
  String get successColor => 'Color de Éxito';

  @override
  String get successColorDesc => 'Acciones positivas, confirmaciones';

  @override
  String get warningColor => 'Color de Advertencia';

  @override
  String get warningColorDesc => 'Precaución, estados pendientes';

  @override
  String get errorColor => 'Color de Error';

  @override
  String get errorColorDesc => 'Errores, acciones destructivas';

  @override
  String get backgroundColors => 'Colores de Fondo';

  @override
  String get backgroundColorsLightDesc =>
      'Superficies de fondo principales para modo claro';

  @override
  String get backgroundColorsDarkDesc =>
      'Superficies de fondo principales para modo oscuro';

  @override
  String get background => 'Fondo';

  @override
  String get backgroundDesc => 'Fondo principal de la aplicación';

  @override
  String get surface => 'Superficie';

  @override
  String get surfaceDesc => 'Tarjetas, diálogos, superficies elevadas';

  @override
  String get surfaceSecondary => 'Superficie Secundaria';

  @override
  String get surfaceSecondaryDesc => 'Tarjetas secundarias, barras laterales';

  @override
  String get border => 'Borde';

  @override
  String get borderDesc => 'Divisores, bordes de tarjetas';

  @override
  String get textColors => 'Colores de Texto';

  @override
  String get textColorsLightDesc => 'Colores de tipografía para modo claro';

  @override
  String get textColorsDarkDesc => 'Colores de tipografía para modo oscuro';

  @override
  String get textPrimary => 'Texto Primario';

  @override
  String get textPrimaryDesc => 'Encabezados, texto importante';

  @override
  String get textSecondary => 'Texto Secundario';

  @override
  String get textSecondaryDesc => 'Descripciones, subtítulos';

  @override
  String previewMode(String mode) {
    return 'Vista previa: Modo $mode';
  }

  @override
  String get dark => 'Oscuro';

  @override
  String get light => 'Claro';

  @override
  String get sampleCardTitle => 'Título de Tarjeta de Ejemplo';

  @override
  String get sampleSecondaryText =>
      'Este es el texto secundario que aparece debajo.';

  @override
  String get primary => 'Primario';

  @override
  String get secondary => 'Secundario';

  @override
  String get warning => 'Advertencia';

  @override
  String get launchAtStartupTitle => 'Iniciar al arrancar';

  @override
  String get launchAtStartupDescription =>
      'Iniciar Scolect automáticamente al iniciar sesión en tu computadora';

  @override
  String get inputMonitoringPermissionTitle =>
      'Supervisión del teclado no disponible';

  @override
  String get inputMonitoringPermissionDescription =>
      'Activa el permiso de supervisión de entrada para registrar la actividad del teclado. Actualmente solo se supervisa el ratón.';

  @override
  String get openSettings => 'Abrir ajustes';

  @override
  String get permissionGrantedTitle => 'Permiso concedido';

  @override
  String get permissionGrantedDescription =>
      'La aplicación necesita reiniciarse para que la supervisión de entrada tenga efecto.';

  @override
  String get continueButton => 'Continuar';

  @override
  String get restartRequiredTitle => 'Reinicio necesario';

  @override
  String get restartRequiredDescription =>
      'Para activar la supervisión del teclado, la aplicación debe reiniciarse. Esto es obligatorio en macOS.';

  @override
  String get restartNote =>
      'La aplicación se volverá a abrir automáticamente después del reinicio.';

  @override
  String get restartNow => 'Reiniciar ahora';

  @override
  String get restartLater => 'Reiniciar más tarde';

  @override
  String get restartFailedTitle => 'Error al reiniciar';

  @override
  String get restartFailedMessage =>
      'No se pudo reiniciar la aplicación automáticamente. Sal (Cmd+Q) y ábrela de nuevo manualmente.';

  @override
  String get exportAnalyticsReport => 'Exportar Informe de Análisis';

  @override
  String get chooseExportFormat => 'Elige el formato de exportación:';

  @override
  String get beautifulExcelReport => 'Hermoso Informe Excel';

  @override
  String get beautifulExcelReportDescription =>
      'Hoja de cálculo colorida y hermosa con gráficos, emojis e información ✨';

  @override
  String get excelReportIncludes => 'El informe Excel incluye:';

  @override
  String get summarySheetDescription =>
      '📊 Hoja de Resumen - Métricas clave con tendencias';

  @override
  String get dailyBreakdownDescription =>
      '📅 Desglose Diario - Patrones de uso visual';

  @override
  String get appsSheetDescription =>
      '📱 Hoja de Apps - Rankings detallados de aplicaciones';

  @override
  String get insightsDescription =>
      '💡 Perspectivas - Recomendaciones inteligentes';

  @override
  String get beautifulExcelExportSuccess =>
      '¡Hermoso informe Excel exportado con éxito! 🎉';

  @override
  String failedToExportReport(String error) {
    return 'Error al exportar informe: $error';
  }

  @override
  String get exporting => 'Exportando...';

  @override
  String get exportExcel => 'Exportar Excel';

  @override
  String get saveAnalyticsReport => 'Guardar Informe de Análisis';

  @override
  String analyticsReportFileName(String timestamp) {
    return 'informe_analitico_$timestamp.xlsx';
  }

  @override
  String get usageAnalyticsReportTitle => 'INFORME DE ANÁLISIS DE USO';

  @override
  String get generated => 'Generado:';

  @override
  String get period => 'Período:';

  @override
  String dateRangeValue(String startDate, String endDate) {
    return '$startDate a $endDate';
  }

  @override
  String get keyMetrics => 'MÉTRICAS CLAVE';

  @override
  String get metric => 'Métrica';

  @override
  String get value => 'Valor';

  @override
  String get change => 'Cambio';

  @override
  String get trend => 'Tendencia';

  @override
  String get productivityRate => 'Tasa de Productividad';

  @override
  String get trendUp => 'Subió';

  @override
  String get trendDown => 'Bajó';

  @override
  String get trendExcellent => 'Excelente';

  @override
  String get trendGood => 'Bueno';

  @override
  String get trendNeedsImprovement => 'Necesita Mejorar';

  @override
  String get trendActive => 'Activo';

  @override
  String get trendNone => 'Ninguno';

  @override
  String get trendTop => 'Top';

  @override
  String get category => 'Categoría';

  @override
  String get percentage => 'Porcentaje';

  @override
  String get visual => 'Visual';

  @override
  String get statistics => 'ESTADÍSTICAS';

  @override
  String get averageDaily => 'Promedio Diario';

  @override
  String get highestDay => 'Día Más Alto';

  @override
  String get lowestDay => 'Día Más Bajo';

  @override
  String get day => 'Día';

  @override
  String get applicationUsageDetails => 'DETALLES DE USO DE APLICACIONES';

  @override
  String get totalApps => 'Total de Apps:';

  @override
  String get productiveApps => 'Apps Productivas:';

  @override
  String get rank => 'Puesto';

  @override
  String get application => 'Aplicación';

  @override
  String get time => 'Tiempo';

  @override
  String get percentOfTotal => '% del Total';

  @override
  String get type => 'Tipo';

  @override
  String get usageLevel => 'Nivel de Uso';

  @override
  String get leisure => 'Ocio';

  @override
  String get usageLevelVeryHigh => 'Muy Alto ||||||||';

  @override
  String get usageLevelHigh => 'Alto ||||||';

  @override
  String get usageLevelMedium => 'Medio ||||';

  @override
  String get usageLevelLow => 'Bajo ||';

  @override
  String get keyInsightsTitle => 'PERSPECTIVAS Y RECOMENDACIONES CLAVE';

  @override
  String get personalizedRecommendations => 'RECOMENDACIONES PERSONALIZADAS';

  @override
  String insightHighDailyUsage(String hours) {
    return 'Alto Uso Diario: Promediando $hours horas diarias de tiempo de pantalla';
  }

  @override
  String insightLowDailyUsage(String hours) {
    return 'Bajo Uso Diario: Promediando $hours horas diarias - ¡excelente equilibrio!';
  }

  @override
  String insightModerateUsage(String hours) {
    return 'Uso Moderado: Promediando $hours horas diarias de tiempo de pantalla';
  }

  @override
  String insightExcellentProductivity(String percentage) {
    return 'Productividad Excelente: ¡$percentage% de tu tiempo de pantalla es trabajo productivo!';
  }

  @override
  String insightGoodProductivity(String percentage) {
    return 'Buena Productividad: $percentage% de tu tiempo de pantalla es productivo';
  }

  @override
  String insightLowProductivity(String percentage) {
    return 'Alerta de Baja Productividad: Solo $percentage% del tiempo de pantalla es productivo';
  }

  @override
  String insightFocusSessions(int count, String avgPerDay) {
    return 'Sesiones de Enfoque: Completadas $count sesiones ($avgPerDay por día en promedio)';
  }

  @override
  String insightGreatFocusHabit(int count) {
    return 'Gran Hábito de Enfoque: ¡Has construido una increíble rutina de enfoque con $count sesiones completadas!';
  }

  @override
  String get insightNoFocusSessions =>
      'Sin Sesiones de Enfoque: Considera usar el modo enfoque para aumentar tu productividad';

  @override
  String insightScreenTimeTrend(String direction, String percentage) {
    return 'Tendencia de Tiempo de Pantalla: Tu uso ha $direction un $percentage% comparado con el período anterior';
  }

  @override
  String insightProductiveTimeTrend(String direction, String percentage) {
    return 'Tendencia de Tiempo Productivo: Tu tiempo productivo ha $direction un $percentage% comparado con el período anterior';
  }

  @override
  String get directionIncreased => 'aumentado';

  @override
  String get directionDecreased => 'disminuido';

  @override
  String insightTopCategory(String category, String percentage) {
    return 'Categoría Principal: $category domina con $percentage% de tu tiempo total';
  }

  @override
  String insightMostUsedApp(
      String appName, String percentage, String duration) {
    return 'App Más Usada: $appName representa $percentage% de tu tiempo ($duration)';
  }

  @override
  String insightUsageVaries(String highDay, String multiplier, String lowDay) {
    return 'El Uso Varía Significativamente: $highDay tuvo ${multiplier}x más uso que $lowDay';
  }

  @override
  String get insightNoInsights =>
      'No hay perspectivas significativas disponibles';

  @override
  String get recScheduleFocusSessions =>
      'Intenta programar más sesiones de enfoque durante el día para aumentar la productividad';

  @override
  String get recSetAppLimits =>
      'Considera establecer límites en aplicaciones de ocio';

  @override
  String get recAimForFocusSessions =>
      'Apunta a al menos 1-2 sesiones de enfoque por día para construir un hábito consistente';

  @override
  String get recTakeBreaks =>
      'Tu tiempo de pantalla diario es bastante alto. Intenta tomar descansos regulares usando la regla 20-20-20';

  @override
  String get recSetDailyGoals =>
      'Considera establecer metas diarias de tiempo de pantalla para reducir gradualmente el uso';

  @override
  String get recBalanceEntertainment =>
      'Las apps de entretenimiento ocupan gran parte de tu tiempo. Considera equilibrar con actividades más productivas';

  @override
  String get recReviewUsagePatterns =>
      'Tu tiempo de pantalla ha aumentado significativamente. Revisa tus patrones de uso y establece límites';

  @override
  String get recScheduleFocusedWork =>
      'Tu tiempo productivo ha disminuido. Intenta programar bloques de trabajo enfocado en tu calendario';

  @override
  String get recKeepUpGreatWork =>
      '¡Sigue así! Tus hábitos de tiempo de pantalla se ven saludables';

  @override
  String get recContinueFocusSessions =>
      'Continúa usando sesiones de enfoque para mantener la productividad';

  @override
  String get sheetSummary => 'Resumen';

  @override
  String get sheetDailyBreakdown => 'Desglose Diario';

  @override
  String get sheetApps => 'Apps';

  @override
  String get sheetInsights => 'Perspectivas';

  @override
  String get statusHeader => 'Estado';

  @override
  String workSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesiones de trabajo',
      one: '$count sesión de trabajo',
    );
    return '$_temp0';
  }

  @override
  String get complete => 'Completado';

  @override
  String get inProgress => 'En progreso';

  @override
  String get workTime => 'Tiempo de trabajo';

  @override
  String get breakTime => 'Tiempo de descanso';

  @override
  String get phasesCompleted => 'Fases completadas';

  @override
  String hourMinuteFormat(String hours, String minutes) {
    return '$hours h $minutes min';
  }

  @override
  String hourOnlyFormat(String hours) {
    return '$hours h';
  }

  @override
  String minuteFormat(String minutes) {
    return '$minutes min';
  }

  @override
  String sessionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesiones',
      one: '$count sesión',
    );
    return '$_temp0';
  }

  @override
  String get workPhases => 'Fases de trabajo';

  @override
  String get averageLength => 'Duración promedio';

  @override
  String get mostProductive => 'Más productivo';

  @override
  String get work => 'Trabajo';

  @override
  String get breaks => 'Descansos';

  @override
  String get none => 'Ninguno';

  @override
  String minuteShortFormat(String minutes) {
    return '${minutes}m';
  }

  @override
  String get importTheme => 'Importar tema';

  @override
  String get exportTheme => 'Exportar tema';

  @override
  String get import => 'Importar';

  @override
  String get export => 'Exportar';

  @override
  String get chooseExportMethod => 'Elige cómo exportar tu tema:';

  @override
  String get saveAsFile => 'Guardar como archivo';

  @override
  String get saveThemeAsJSONFile =>
      'Guardar el tema como archivo JSON en tu dispositivo';

  @override
  String get copyToClipboard => 'Copiar al portapapeles';

  @override
  String get copyThemeJSONToClipboard =>
      'Copiar datos del tema al portapapeles';

  @override
  String get share => 'Compartir';

  @override
  String get shareThemeViaSystemSheet =>
      'Compartir tema usando la hoja de compartir del sistema';

  @override
  String get chooseImportMethod => 'Elige cómo importar un tema:';

  @override
  String get loadFromFile => 'Cargar desde archivo';

  @override
  String get selectJSONFileFromDevice =>
      'Selecciona un archivo JSON de tema de tu dispositivo';

  @override
  String get pasteFromClipboard => 'Pegar desde portapapeles';

  @override
  String get importFromClipboardJSON =>
      'Importar tema desde datos JSON del portapapeles';

  @override
  String get importFromFile => 'Importar tema desde un archivo';

  @override
  String get clipboardImportTitle => 'Importar desde el Portapapeles';

  @override
  String get clipboardImportDescription =>
      'Pega o edita los datos JSON del tema a continuación:';

  @override
  String get clipboardImportPlaceholder => 'Pega aquí el JSON del tema...';

  @override
  String clipboardImportErrorLoadFailed(String error) {
    return 'Error al cargar el portapapeles: $error';
  }

  @override
  String get clipboardImportErrorNotJsonObject => 'Se esperaba un objeto JSON';

  @override
  String clipboardImportErrorMissingField(String field) {
    return 'Falta un campo obligatorio: $field';
  }

  @override
  String get clipboardImportErrorInvalidJson => 'Formato JSON no válido';

  @override
  String get clipboardImportValidData => 'Datos del tema válidos';

  @override
  String get themeCreatedSuccessfully => '¡Tema creado exitosamente!';

  @override
  String get themeUpdatedSuccessfully => '¡Tema actualizado exitosamente!';

  @override
  String get themeDeletedSuccessfully => '¡Tema eliminado exitosamente!';

  @override
  String get themeExportedSuccessfully => '¡Tema exportado exitosamente!';

  @override
  String get themeCopiedToClipboard => '¡Tema copiado al portapapeles!';

  @override
  String themeImportedSuccessfully(String themeName) {
    return '¡Tema \"$themeName\" importado exitosamente!';
  }

  @override
  String get noThemeDataFound => 'No se encontraron datos del tema';

  @override
  String get invalidThemeFormat =>
      'Formato de tema inválido. Por favor, verifica los datos JSON.';

  @override
  String get trackingModeTitle => 'Modo de seguimiento';

  @override
  String get trackingModeDescription =>
      'Elige cómo se rastrea el uso de la aplicación';

  @override
  String get trackingModePolling => 'Estándar (Bajo consumo)';

  @override
  String get trackingModePrecise => 'Preciso (Alta precisión)';

  @override
  String get trackingModePollingHint =>
      'Comprueba cada minuto - menor uso de recursos';

  @override
  String get trackingModePreciseHint =>
      'Seguimiento en tiempo real - mayor precisión, más recursos';

  @override
  String get trackingModeChangeError =>
      'Error al cambiar el modo de seguimiento. Por favor, inténtalo de nuevo.';

  @override
  String get errorTitle => 'Error';

  @override
  String get monitorKeyboardTitle => 'Monitorear Teclado';

  @override
  String get monitorKeyboardDescription =>
      'Rastrear la actividad del teclado para detectar la presencia del usuario';

  @override
  String get changelogWhatsNew => 'Novedades';

  @override
  String changelogReleasedOn(String date) {
    return 'Publicado el $date';
  }

  @override
  String get changelogNoContent =>
      'No hay registro de cambios disponible para esta versión.';

  @override
  String get changelogUnableToLoad =>
      'No se puede cargar el registro de cambios';

  @override
  String get changelogErrorDescription =>
      'No se pudo recuperar el registro de cambios de esta versión. Comprueba tu conexión a internet o visita la página de versiones de GitHub.';

  @override
  String get allTracking => 'Todas las apps';

  @override
  String get notTracking => 'No rastreadas';

  @override
  String get allVisibility => 'Todas';

  @override
  String get visible => 'Visibles';

  @override
  String get hidden => 'Ocultas';

  @override
  String get todaysLimitUsage => 'Uso del límite de hoy';

  @override
  String get thisWeekAtAGlance => 'Esta semana de un vistazo';

  @override
  String get hourlyActivityHeatmap => 'Mapa de calor de actividad por hora';

  @override
  String get productivityScore => 'Puntuación de productividad';

  @override
  String get streaks => 'Rachas';

  @override
  String get weekOverWeek => 'Semana a semana';

  @override
  String get sameAsLastWeek => 'Igual que la semana pasada';

  @override
  String moreUsageThanLastWeek(String percent) {
    return '$percent% más que la semana pasada';
  }

  @override
  String lessUsageThanLastWeek(String percent) {
    return '$percent% menos que la semana pasada';
  }

  @override
  String limitExceededBy(String duration) {
    return 'Límite excedido por $duration';
  }

  @override
  String timeRemaining(String duration) {
    return '$duration restante';
  }

  @override
  String get totalSessions => 'Sesiones totales';

  @override
  String get avgSession => 'Sesión promedio';

  @override
  String get mostActive => 'Más activo';

  @override
  String get peakUsage => 'Uso máximo';

  @override
  String get dailyAverage => 'Promedio diario';

  @override
  String get daysUsedInARow => 'Días de uso consecutivos';

  @override
  String get daysSingular => 'día';

  @override
  String get daysPlural => 'días';

  @override
  String get daysOverLimitInARow => 'Días consecutivos por encima del límite';

  @override
  String get withinLimitAllWeek => 'Dentro del límite toda la semana';

  @override
  String get productivityScoreGreat => 'Excelente';

  @override
  String get productivityScoreModerate => 'Moderado';

  @override
  String get productivityScoreNeedsAttention => 'Necesita atención';

  @override
  String get productiveAppMotivation => 'App productiva — sigue así';

  @override
  String get nonProductiveAppSuggestion =>
      'No productiva — considera reducir su uso';

  @override
  String get legendUsage => 'Uso';

  @override
  String get legendAverage => 'Promedio';

  @override
  String get legendLimit => 'Límite';

  @override
  String get chartPeak => 'Máximo';

  @override
  String overLimitBy(String duration) {
    return '+$duration por encima del límite';
  }

  @override
  String get noData => 'Sin datos';

  @override
  String get yesterday => 'Ayer';

  @override
  String get changelog => 'Registro de cambios';

  @override
  String get exportingLabel => 'Exportando...';

  @override
  String get exportExcelLabel => 'Exportar Excel';

  @override
  String get dailyResetTimeTitle => 'Hora de reinicio diario';

  @override
  String get dailyResetTimeDescription =>
      'Establece la hora a la que el contador de tiempo de pantalla se reinicia para un nuevo día.';

  @override
  String narrativeTodaySpent(String timeStr) {
    return 'Hoy pasaste $timeStr en tu computadora.';
  }

  @override
  String narrativeMostFocused(String start, String end) {
    return 'Tu momento de mayor concentración fue de $start a $end.';
  }

  @override
  String narrativeFocusSessions(
      int focusSessions, int focusSessionsCount, int fsMinutes) {
    String _temp0 = intl.Intl.pluralLogic(
      focusSessionsCount,
      locale: localeName,
      other: 'sesiones',
      one: 'sesión',
    );
    return 'Completaste $focusSessions $_temp0 de concentración con un total de ${fsMinutes}m.';
  }

  @override
  String narrativeCheckedAppShort(String topAppName, int topAppOpenCount) {
    return 'Revisaste $topAppName $topAppOpenCount veces pero mantuviste cada visita corta.';
  }

  @override
  String narrativeCheckedAppLong(
      String topAppName, int topAppOpenCount, int topAppOpenCountPlural) {
    String _temp0 = intl.Intl.pluralLogic(
      topAppOpenCountPlural,
      locale: localeName,
      other: 'sesiones',
      one: 'sesión',
    );
    return 'La mayor parte de tu tiempo en $topAppName fue en $topAppOpenCount $_temp0.';
  }

  @override
  String get narrativeToneSolid => 'Día sólido.';

  @override
  String get narrativeToneDecent => 'Progreso decente.';

  @override
  String get narrativeToneLight => 'Día ligero — nada malo con eso.';

  @override
  String get narrativeToneImprove => 'Espacio para mejorar mañana.';

  @override
  String get habitDnaTitle => 'Tu ADN de Hábitos';

  @override
  String habitDnaAnalyzed(int daysAnalyzed) {
    return '${daysAnalyzed}d analizados';
  }

  @override
  String get habitDnaChronotype => 'Cronotipo';

  @override
  String get habitDnaWorkStyle => 'Estilo de Trabajo';

  @override
  String get habitDnaPeakFocus => 'Concentración Máxima';

  @override
  String get habitDnaAvgSession => 'Sesión Promedio';

  @override
  String get habitDnaBestDay => 'Mejor Día';

  @override
  String get habitDnaRoughDay => 'Día Difícil';

  @override
  String habitDnaKryptonite(String appName) {
    return 'Mayor distracción: $appName';
  }

  @override
  String get chronotypeMorning => 'Persona Mañanera';

  @override
  String get chronotypeAfternoon => 'Pico por la Tarde';

  @override
  String get chronotypeNight => 'Ave Nocturna';

  @override
  String get chronotypeMixed => 'Mixto';

  @override
  String get workStyleDeep => 'Enfoque Profundo';

  @override
  String get workStyleSwitcher => 'Cambio de Tareas';

  @override
  String get workStyleBalanced => 'Equilibrado';

  @override
  String timeFormatAm(int hour) {
    return '$hour AM';
  }

  @override
  String timeFormatPm(int hour) {
    return '$hour PM';
  }

  @override
  String get timeFormatMidnight => 'Medianoche';

  @override
  String get timeFormatNoon => 'Mediodía';

  @override
  String get weeklyStoryTitle => 'Esta Semana';

  @override
  String weeklyStoryWeekNumber(int weekNumber) {
    return 'Semana $weekNumber';
  }

  @override
  String weeklyStoryHeadline(int weekNumber, String timeStr) {
    return 'Semana $weekNumber — $timeStr en pantalla hasta ahora.';
  }

  @override
  String weeklyStoryReclaimed(String diff) {
    return 'Has recuperado $diff en comparación con la Semana 1.';
  }

  @override
  String weeklyStoryUp(String diff) {
    return 'El tiempo de pantalla aumentó $diff respecto a la Semana 1.';
  }

  @override
  String weeklyStoryImprovementArea(String timeLabel, String worstCat) {
    return 'Aún trabajando en: $timeLabel en $worstCat.';
  }

  @override
  String get weekdayNameMonday => 'Lunes';

  @override
  String get weekdayNameTuesday => 'Martes';

  @override
  String get weekdayNameWednesday => 'Miércoles';

  @override
  String get weekdayNameThursday => 'Jueves';

  @override
  String get weekdayNameFriday => 'Viernes';

  @override
  String get weekdayNameSaturday => 'Sábado';

  @override
  String get weekdayNameSunday => 'Domingo';

  @override
  String get weekdayNameUnknown => 'ese día';

  @override
  String get browserTitle => 'Navegador';

  @override
  String get browserWebsiteTracking => 'Seguimiento de sitios web';

  @override
  String get browserSubtitle => 'Rastrea y gestiona el uso de tus sitios web';

  @override
  String get browserToday => 'Hoy';

  @override
  String get browserSites => 'Sitios';

  @override
  String get browserSevenDayActivity => 'Actividad de 7 días';

  @override
  String get browserExtensionSettings => 'Configuración de la Extensión';

  @override
  String get browserSyncing => 'Sincronizando';

  @override
  String get browserTabOverview => 'Resumen';

  @override
  String get browserTabWebsites => 'Sitios web';

  @override
  String get browserTabCategories => 'Categorías';

  @override
  String get browserTabLimits => 'Límites';

  @override
  String get browserTabHistory => 'Historial';

  @override
  String get browserHistoryTitle => 'Resumen Semanal';

  @override
  String get browserHistorySubtitle =>
      'Tu tiempo de navegación en los últimos 7 días';

  @override
  String get browserHistoryNoData => 'Aún no hay datos de navegación';

  @override
  String get browserHistoryAvgPerDay => 'Prom. / día';

  @override
  String get browserHistoryPeakDay => 'Día pico';

  @override
  String get browserHistoryTotalWeek => 'Total esta semana';

  @override
  String get browserHistoryTopSites => 'Sitios más visitados esta semana';

  @override
  String get browserTodayWebTime => 'Tiempo Web de Hoy';

  @override
  String get browserSitesVisited => 'Sitios Visitados';

  @override
  String get browserPageVisits => 'Visitas a Páginas';

  @override
  String get browserTopSitesToday => 'Sitios Más Visitados Hoy';

  @override
  String get browserViewAll => 'Ver todo →';

  @override
  String get browserNoWebActivityTitle => 'Aún no hay actividad web hoy';

  @override
  String get browserNoActivityWebSubtitle =>
      'Navega por la web para comenzar a rastrear tu tiempo';

  @override
  String get browserNoActivityDesktopSubtitle =>
      'Instala la extensión del navegador para comenzar a rastrear';

  @override
  String get browserNoCategoriesTitle => 'Aún no hay categorías';

  @override
  String get browserNoCategoriesSubtitle =>
      'Las categorías aparecen una vez que se rastreen los sitios web';

  @override
  String get browserByCategory => 'Por Categoría';

  @override
  String browserVisitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count visitas',
      one: '1 visita',
    );
    return '$_temp0';
  }

  @override
  String get browserSearchPlaceholder => 'Buscar sitio web o dominio…';

  @override
  String get browserFilterAllTracking => 'Todo el Seguimiento';

  @override
  String get browserFilterTracked => 'Rastreado';

  @override
  String get browserFilterUntracked => 'Sin rastrear';

  @override
  String get browserFilterAllTypes => 'Todos los Tipos';

  @override
  String get browserFilterUnproductive => 'Improductivo';

  @override
  String browserWebsiteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sitios web',
      one: '1 sitio web',
    );
    return '$_temp0';
  }

  @override
  String get browserColumnDomain => 'Dominio';

  @override
  String get browserColumnTimeToday => 'Tiempo Hoy';

  @override
  String get browserColumnVisits => 'Visitas';

  @override
  String get browserColumnTracking => 'Seguimiento';

  @override
  String get browserNoWebsitesTitle => 'No se encontraron sitios web';

  @override
  String get browserNoWebsitesWebSubtitle =>
      'Navega por la web — tus sitios aparecerán aquí.';

  @override
  String get browserNoWebsitesDesktopSubtitle =>
      'Intenta ajustar tus filtros o espera a que la\nextensión sincronice algunos datos.';

  @override
  String get browserTimeDistribution => 'Distribución del Tiempo';

  @override
  String browserSiteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sitios',
      one: '1 sitio',
    );
    return '$_temp0';
  }

  @override
  String get browserActiveLimits => 'Límites Activos';

  @override
  String browserActiveLimitsSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sitios web con límites diarios',
      one: '1 sitio web con límites diarios',
    );
    return '$_temp0';
  }

  @override
  String get browserNoLimitsTitle => 'No hay límites establecidos';

  @override
  String get browserNoLimitsSubtitle =>
      'Establece límites de tiempo diarios abajo';

  @override
  String get browserAllWebsites => 'Todos los Sitios Web';

  @override
  String get browserAllWebsitesSubtitle =>
      'Toca un sitio para establecer o cambiar su límite diario';

  @override
  String get browserAllSitesHaveLimits => 'Todos los sitios tienen límites';

  @override
  String browserShowMoreSites(int count, int remaining) {
    return 'Mostrar $count más ($remaining restantes)';
  }

  @override
  String get browserNoWebsitesTrackedTitle =>
      'Aún no se ha rastreado ningún sitio web';

  @override
  String get browserNoWebsitesTrackedWebSubtitle =>
      'Navega por la web para ver tus sitios aquí';

  @override
  String get browserNoWebsitesTrackedDesktopSubtitle =>
      'Instala la extensión y navega para comenzar';

  @override
  String browserDailyLimitDialog(String domain) {
    return 'Límite Diario – $domain';
  }

  @override
  String get browserDailyLimitDialogDesc =>
      'Establece cuánto tiempo puedes visitar este sitio por día.';

  @override
  String get browserHours => 'Horas';

  @override
  String get browserRemoveLimit => 'Eliminar Límite';

  @override
  String browserTimeUsed(String time) {
    return '$time usado';
  }

  @override
  String get browserSetLimit => 'Establecer límite';

  @override
  String get browserExtensionMode => 'Modo de Extensión';

  @override
  String get browserDesktopAppUrl => 'URL de la App de Escritorio';

  @override
  String get browserDesktopAppUrlDesc =>
      'La URL donde la app de escritorio de Scolect ejecuta su servidor local.';

  @override
  String get browserAbout => 'Acerca de';

  @override
  String get browserAboutExtension => 'Extensión';

  @override
  String get browserAboutExtensionValue => 'Scolect – Web Time Tracker';

  @override
  String get browserAboutVersion => 'Versión';

  @override
  String get browserAboutStorage => 'Almacenamiento';

  @override
  String get browserAboutStorageValue => 'chrome.storage.local';

  @override
  String get browserAboutHistory => 'Historial';

  @override
  String get browserAboutHistoryValue => 'Últimos 30 días conservados';

  @override
  String get browserConnectedBrowsers => 'Navegadores conectados';

  @override
  String get browserConnectedBrowsersDesc =>
      'Navegadores que han sincronizado datos de sitios web con esta app de escritorio. Renómbralos para tu referencia o elimina los que ya no uses.';

  @override
  String get browserConnectedBrowsersEmpty =>
      'Aún no se ha conectado ningún navegador.';

  @override
  String get browserSourceAllBrowsers => 'Todos los navegadores';

  @override
  String browserSourceDefaultName(int index) {
    return 'Navegador $index';
  }

  @override
  String get browserSourceLastSeen => 'Visto por última vez';

  @override
  String browserSourceLastSeenDaysAgo(int days) {
    return 'hace $days días';
  }

  @override
  String get browserRenameDialogTitle => 'Renombrar navegador';

  @override
  String get browserSourcePingTooltip => 'Localizar / Hacer ping al navegador';

  @override
  String browserSourcePingSent(String name) {
    return 'Ping enviado a $name';
  }

  @override
  String get browserSourceRemoveTitle => '¿Eliminar navegador?';

  @override
  String browserSourceRemoveConfirm(String name) {
    return '¿Quitar \"$name\" de tus navegadores conectados? Su historial de uso se conservará, pero deberá volver a conectarse para sincronizar de nuevo.';
  }

  @override
  String get browserLimitsScopeTitle => 'Ámbito de límites de sitios web';

  @override
  String get browserLimitsScopeSubtitle =>
      'Elige si los límites de sitios web y el seguimiento se aplican por perfil de navegador o globalmente en todos los navegadores.';

  @override
  String get browserLimitsScopeScoped => 'Por perfil de navegador (específico)';

  @override
  String get browserLimitsScopeScopedDesc =>
      'Los límites se aplican solo al perfil de navegador específico donde se configuraron.';

  @override
  String get browserLimitsScopeGlobal => 'Global (entre navegadores)';

  @override
  String get browserLimitsScopeGlobalDesc =>
      'Los límites se aplican en conjunto a todos los navegadores conectados.';

  @override
  String get browserSourceRemoveAction => 'Eliminar';

  @override
  String get browserDangerZone => 'Zona de Peligro';

  @override
  String get browserClearDataTitle => 'Borrar Todos los Datos de Sitios Web';

  @override
  String get browserClearDataDesc =>
      'Elimina permanentemente todo el historial de sitios web rastreados. Esto no se puede deshacer.';

  @override
  String get browserClearDataButton => 'Borrar Datos';

  @override
  String get browserAreYouSure => '¿Estás seguro?';

  @override
  String get browserYesDelete => 'Sí, Eliminar';

  @override
  String get browserDesktopUrlSaved => 'URL de escritorio guardada';

  @override
  String get browserDataCleared => 'Todos los datos de sitios web borrados';

  @override
  String get browserTrackingActive => 'Seguimiento Activo';

  @override
  String get browserTrackingActiveDesc =>
      'Tu actividad de navegación está siendo rastreada y\nsincronizada con la app de escritorio de Scolect.';

  @override
  String get browserConnectedToDesktop => 'Conectado a Scolect Desktop';

  @override
  String get browserDesktopNotReachable => 'Scolect Desktop no es accesible';

  @override
  String get browserRefreshSyncStatus => 'Actualizar estado de sincronización';

  @override
  String get browserSwitchToStandalone => 'Cambiar al modo Independiente →';

  @override
  String get browserSetupTitle => 'Conectar Extensión de Navegador';

  @override
  String get browserSetupSubtitle =>
      'Activa el servidor local para que la extensión de navegador de Scolect pueda sincronizar tu actividad web con la aplicación de escritorio.';

  @override
  String get browserSetupEnableServer => 'Activar Servidor de Extensión';

  @override
  String browserSetupServerRunning(int port) {
    return 'Servidor en ejecución · puerto $port';
  }

  @override
  String get browserSetupServerOff => 'Servidor desactivado';

  @override
  String get browserSetupStep1 =>
      'Activa el servidor usando el interruptor de arriba';

  @override
  String get browserSetupStep2 =>
      'Instala la extensión de Scolect en tu navegador';

  @override
  String get browserSetupStep3 => 'Abre tu navegador y visita cualquier sitio';

  @override
  String get browserSetupStep4 =>
      'La actividad web aparecerá aquí automáticamente';

  @override
  String get browserSetupHowTo => 'Cómo comenzar';

  @override
  String get browserSetupServerActive => 'Servidor Activo';

  @override
  String get browserSetupServerActiveDesc =>
      'Tu extensión de navegador ahora puede conectarse y sincronizar datos.';

  @override
  String get browserSyncedJustNow => 'Sincronizado ahora mismo';

  @override
  String browserSyncedMinutesAgo(int minutes) {
    return 'Sincronizado hace $minutes min';
  }

  @override
  String browserSyncedHoursAgo(int hours) {
    return 'Sincronizado hace $hours h';
  }

  @override
  String get browserNeverSynced => 'Aún no sincronizado';

  @override
  String get browserSyncStalled =>
      'Sincronización interrumpida — comprueba la extensión';

  @override
  String get browserServerPort => 'Puerto del Servidor';

  @override
  String get browserServerPortDesc =>
      'Puerto en el que escucha el servidor local. Cámbialo si el puerto 46000 ya está en uso.';

  @override
  String get browserServerPortSaved =>
      'Puerto actualizado — extensión reconectando';

  @override
  String get browserServerPortInvalid => 'Ingresa un puerto entre 1024 y 65535';

  @override
  String get browserServerBindFailed =>
      'No se pudo iniciar el servidor — este puerto puede estar en uso';

  @override
  String get browserDisableServer => 'Desactivar Servidor de Extensión';

  @override
  String get browserDesktopClearDataTitle => 'Eliminar Datos del Navegador';

  @override
  String get browserDesktopClearDataDescription =>
      'Elimina todo el historial de uso de sitios web y la configuración sincronizada desde la extensión del navegador. Los datos de seguimiento de aplicaciones nativas no se verán afectados.';

  @override
  String get browserDesktopClearDataButtonLabel =>
      'Eliminar Datos del Navegador';

  @override
  String get browserDesktopClearDataDialogTitle =>
      '¿Eliminar Datos del Navegador?';

  @override
  String get browserDesktopClearDataDialogContent =>
      'Esto eliminará permanentemente todo el historial de uso de sitios web y la configuración de sitios sincronizada desde la extensión del navegador. Los datos de seguimiento de aplicaciones nativas no se verán afectados. No podrás recuperar estos datos. ¿Deseas continuar?';

  @override
  String get browserEditSiteName => 'Editar nombre de visualización';

  @override
  String get browserSiteNameHint => 'Nombre de visualización (ej. YouTube)';

  @override
  String get browserNoDataYet => 'Sin datos aún';

  @override
  String get browserNoProductiveSites =>
      'No hay sitios productivos registrados';

  @override
  String get browserDays => 'días';

  @override
  String browserProductivePercent(int percent) {
    return '$percent% Productivo';
  }

  @override
  String browserLimitsBadge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count límites',
      one: '1 límite',
    );
    return '$_temp0';
  }

  @override
  String get browserTopFocus => 'Enfoque principal';

  @override
  String get browserLimitsHealth => 'Estado de límites';

  @override
  String get browserAllRespected => 'Todos respetados';

  @override
  String browserLimitsExceeded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count excedidos',
      one: '1 excedido',
    );
    return '$_temp0';
  }

  @override
  String browserLimitsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count límites activos',
      one: '1 límite activo',
    );
    return '$_temp0';
  }

  @override
  String get browserCategoryShare => 'Cuota por categoría';

  @override
  String get browserProductiveTime => 'Tiempo productivo';

  @override
  String get browserColumnDailyLimit => 'Límite diario';

  @override
  String get browserDistracting => 'Distractor';

  @override
  String get browserClassification => 'Clasificación';

  @override
  String get browserPageSessions => 'Sesiones de página';

  @override
  String get browserTotalTimeToday => 'Tiempo total hoy';

  @override
  String get browserOpenInBrowser => 'Abrir en el navegador';

  @override
  String get browserEditDailyLimit => 'Editar límite';

  @override
  String get browserSetDailyLimit => 'Establecer límite diario';

  @override
  String get browserRecommendedLimits => 'Límites recomendados';

  @override
  String get browserRecommendedLimitsDesc =>
      'Uso elevado detectado hoy en estos sitios sin límite';

  @override
  String get browserSetOneHourLimit => 'Fijar límite de 1h';

  @override
  String get browserCustom => 'Personalizado';

  @override
  String get browserPeriodTotal => 'Total del período';

  @override
  String get browserActiveDays => 'Días activos';

  @override
  String get browserDayInspector => 'Inspector del día';

  @override
  String get browserDayInspectorPrompt =>
      'Haz clic en una barra del gráfico para ver los sitios web más visitados ese día.';

  @override
  String browserVsAverage(String percent) {
    return '$percent% vs promedio';
  }

  @override
  String browserTopSitesOnDate(String date) {
    return 'Sitios principales el $date';
  }

  @override
  String get browserLast7Days => '7 días';

  @override
  String get browserLast14Days => '14 días';

  @override
  String get browserLast30Days => '30 días';

  @override
  String get browserLimitsExtensionInfo =>
      'Los límites del navegador se aplican mediante la extensión de Chrome';

  @override
  String get browserLimitsExtensionInfoDesc =>
      'Al alcanzar un límite diario, la extensión bloquea automáticamente el acceso a ese dominio en el navegador.';

  @override
  String browserSevenDayTotalSummary(String time, int visits) {
    return 'Total 7d: $time · $visits visitas';
  }

  @override
  String get browserAllSitesHaveLimitsSubtitle =>
      'Todos los sitios web rastreados tienen límites configurados.';

  @override
  String get browserActiveLimitsHealthSafe =>
      'Todos los límites están dentro de los umbrales seguros.';

  @override
  String browserActiveLimitsHealthWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¡$count sitios web han superado sus límites diarios!',
      one: '¡1 sitio web ha superado su límite diario!',
    );
    return '$_temp0';
  }

  @override
  String browserShareOfWeb(int percent) {
    return '$percent% de la web';
  }

  @override
  String get browserLimitEnforced => 'Límite aplicado';

  @override
  String get browserClickToSetLimitPrompt =>
      'Haz clic para establecer un límite';

  @override
  String get webExportDataDescription =>
      'Descargar todos los datos de la extensión como archivo de copia de seguridad JSON';

  @override
  String get webImportDataDescription =>
      'Restaurar los datos de la extensión desde un archivo JSON exportado previamente';

  @override
  String get webExportSuccessTitle => 'Exportación correcta';

  @override
  String get webExportSuccessMessage =>
      'Tus datos se han descargado como un archivo JSON.';

  @override
  String get webImportSuccessTitle => 'Importación correcta';

  @override
  String webImportSuccessMessage(int count) {
    return 'Se han restaurado $count claves de almacenamiento.';
  }

  @override
  String get webImportConfirmTitle => '¿Restaurar desde la copia de seguridad?';

  @override
  String get webImportConfirmMessage =>
      'Esto sobrescribirá los datos actuales de tu extensión con el contenido del archivo de copia de seguridad. Se reemplazarán los datos existentes para las claves restauradas.';

  @override
  String get webImportConfirmButton => 'Restaurar';

  @override
  String get blockOverlayBadge => 'Scolect Tiempo de Pantalla';

  @override
  String get blockOverlayTitle => 'Límite Diario Alcanzado';

  @override
  String get blockOverlayTimeSpent => 'Tiempo usado';

  @override
  String get blockOverlayDailyLimit => 'Límite diario';

  @override
  String get blockOverlayVisitsToday => 'Visitas hoy';

  @override
  String get blockOverlayResetsIn => 'Se restablece en';

  @override
  String get blockOverlayGoBack => 'Volver';

  @override
  String get blockOverlayOpenDashboard => 'Abrir panel';

  @override
  String get blockOverlayUnblockToday => 'Desbloquear por hoy';

  @override
  String blockOverlayUnblockConfirmLabel(String siteName) {
    return 'Escribe $siteName para desbloquear por el resto del día:';
  }

  @override
  String get blockOverlayUnblockButton => 'Desbloquear';

  @override
  String get blockOverlayFooter => 'Scolect · rastreador de tiempo de pantalla';

  @override
  String get markAsPrivate => 'Privado';

  @override
  String get privateModeUnlockTitle => 'Desbloquear modo privado';

  @override
  String get privateModePasswordPlaceholder => 'Contraseña';

  @override
  String get privateModeConfirmPasswordPlaceholder => 'Confirmar contraseña';

  @override
  String get privateModeIncorrectPassword => 'Contraseña incorrecta';

  @override
  String get privateModeUnlockAction => 'Desbloquear';

  @override
  String get privateModeShowAction => 'Mostrar elementos privados';

  @override
  String get privateModeHideAction => 'Ocultar elementos privados';

  @override
  String get privateModeLockHint => 'Haz clic derecho para bloquear ahora';

  @override
  String get privateModeShowOnlyDescription =>
      'Muestra solo las aplicaciones y sitios web marcados como privados, en lugar de tu vista habitual. También disponible desde la barra de título.';

  @override
  String get privateModeSectionTitle => 'Modo privado';

  @override
  String get privateModeSetPasswordTitle => 'Establecer contraseña';

  @override
  String get privateModeChangePasswordTitle => 'Cambiar contraseña';

  @override
  String get privateModePasswordDescription =>
      'Establece una contraseña para ocultar las aplicaciones y sitios web marcados como privados hasta que se desbloqueen.';

  @override
  String get privateModeSetPasswordAction => 'Establecer contraseña';

  @override
  String get privateModeChangePasswordAction => 'Cambiar contraseña';

  @override
  String get privateModePasswordEmpty => 'La contraseña no puede estar vacía';

  @override
  String get privateModePasswordMismatch => 'Las contraseñas no coinciden';

  @override
  String get privateModeIncludeInTotalsTitle =>
      'Incluir elementos privados en los totales';

  @override
  String get privateModeIncludeInTotalsDescription =>
      'Al activarse, las aplicaciones y sitios web privados seguirán contándose en los totales diarios incluso mientras estén ocultos.';

  @override
  String get privateModeSessionTimeoutTitle => 'Bloqueo automático tras';

  @override
  String get privateModeSessionTimeoutDescription =>
      'El modo privado se vuelve a bloquear automáticamente después de esta cantidad de minutos.';

  @override
  String get privateModeResetPasswordTitle => 'Restablecer contraseña';

  @override
  String get privateModeResetPasswordDescription =>
      'Borra tu contraseña del modo privado. Los elementos ya marcados como privados permanecerán privados hasta que establezcas una nueva contraseña; no es posible recuperar la contraseña.';

  @override
  String get privateModeResetPasswordAction => 'Restablecer contraseña';

  @override
  String get privateModeForgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get privateModeRecoveryTitle => 'Recuperar modo privado';

  @override
  String get privateModeRecoveryTabBackupCode => 'Código de respaldo';

  @override
  String get privateModeRecoveryTabSecurityQuestion => 'Pregunta de seguridad';

  @override
  String get privateModeBackupCodePlaceholder => 'XXXX-XXXX-XXXX-XXXX';

  @override
  String get privateModeSecurityAnswerPlaceholder => 'Tu respuesta';

  @override
  String get privateModeRecoveryIncorrect =>
      'No coincide. Por favor, inténtalo de nuevo.';

  @override
  String get privateModeRecoverySuccessTitle => 'Identidad verificada';

  @override
  String get privateModeRecoverySuccessDescription =>
      'Se ha eliminado tu contraseña antigua. Establece una nueva contraseña para continuar; también recibirás un nuevo código de respaldo y una nueva pregunta de seguridad.';

  @override
  String get privateModeSetupRecoveryTitle => 'Configurar recuperación';

  @override
  String get privateModeBackupCodeGeneratedTitle => 'Tu código de respaldo';

  @override
  String get privateModeBackupCodeWarning =>
      'Guarda este código en un lugar seguro. Solo se mostrará una vez y lo necesitarás si olvidas tu contraseña.';

  @override
  String get privateModeCopyBackupCode => 'Copiar';

  @override
  String get privateModeBackupCodeCopied => 'Código de respaldo copiado';

  @override
  String get privateModeDownloadBackupCode => 'Descargar';

  @override
  String get privateModeSecurityQuestionLabel => 'Pregunta de seguridad';

  @override
  String get privateModeSecurityAnswerLabel => 'Tu respuesta';

  @override
  String get privateModeSecurityQuestionCustomOption =>
      'Escribir mi propia pregunta…';

  @override
  String get privateModeChooseSecurityQuestion =>
      'Elige una pregunta de seguridad';

  @override
  String get privateModeSecurityAnswerEmpty =>
      'La respuesta no puede estar vacía';

  @override
  String get privateModeIveSavedThis => 'He guardado este código de respaldo';

  @override
  String get privateModeRecoveryOptionsTitle => 'Opciones de recuperación';

  @override
  String get privateModeRecoveryOptionsDescription =>
      'Regenera tu código de respaldo y pregunta de seguridad sin cambiar tu contraseña.';

  @override
  String get privateModeRegenerateRecoveryAction => 'Regenerar';

  @override
  String get privateModeQuestionPetName =>
      '¿Cómo se llamaba tu primera mascota?';

  @override
  String get privateModeQuestionBirthCity => '¿En qué ciudad naciste?';

  @override
  String get privateModeQuestionFirstSchool =>
      '¿Cómo se llamaba tu primera escuela?';

  @override
  String get privateModeQuestionMotherMaidenName =>
      '¿Cuál es el apellido de soltera de tu madre?';

  @override
  String get privateModeQuestionFavoriteBook => '¿Cuál es tu libro favorito?';

  @override
  String get privateModeNotSetUpDescription =>
      'Configura el modo privado en Ajustes para mantener las aplicaciones y sitios web confidenciales fuera de tu vista habitual.';

  @override
  String get privateModeGoToSettingsAction => 'Ir a Ajustes';

  @override
  String get privateModeLockedDescription =>
      'Desbloquea para ver tus aplicaciones y sitios web privados.';

  @override
  String get privateModeUnlockedDescription =>
      'Aplicaciones y sitios web que has marcado como privados.';

  @override
  String get privateModeNoItemsDescription =>
      'Aún no se realiza el seguimiento de aplicaciones o sitios web privados. Marca un elemento como privado desde sus detalles para verlo aquí.';

  @override
  String get privateModeItemsCount => 'Elementos privados';

  @override
  String get permissionBannerNotificationsDisabled =>
      'Notificaciones desactivadas';

  @override
  String get permissionBannerSystemDesc =>
      'Activa las notificaciones en los Ajustes del sistema para recibir alertas de sesiones de enfoque.';

  @override
  String get permissionBannerOpenSystemSettings => 'Abrir Ajustes del sistema';

  @override
  String get permissionBannerAppDesc =>
      'Activa las notificaciones en los ajustes de la aplicación para recibir alertas de sesiones de enfoque.';

  @override
  String get permissionBannerFocusDisabled =>
      'Notificaciones de enfoque desactivadas';

  @override
  String get permissionBannerFocusDesc =>
      'Activa las notificaciones del modo de enfoque en los ajustes para recibir alertas de sesión.';

  @override
  String get topWebsites => 'Sitios web principales';

  @override
  String get noWebsitesTrackedYet =>
      'Aún no se realiza el seguimiento de sitios web';

  @override
  String get browserDetailBlockedTooltip =>
      'Límite diario alcanzado – el sitio está bloqueado';

  @override
  String get browserDetailTimeToday => 'Tiempo hoy';

  @override
  String get browserDetailVisitsToday => 'Visitas hoy';

  @override
  String get browserDetailDailyLimit => 'Límite diario';

  @override
  String get browserChartLegendTime => 'Tiempo';

  @override
  String get browserChartLegendVisits => 'Visitas';

  @override
  String get blockingBehaviorTitle => 'Comportamiento de bloqueo';

  @override
  String get blockingBehaviorNotificationOnlyTitle => 'Solo notificación';

  @override
  String get blockingBehaviorNotificationOnlySubtitle =>
      'Te avisa cuando se alcanza un límite, sin ninguna otra acción.';

  @override
  String get blockingBehaviorSoftBlockTitle => 'Bloqueo suave';

  @override
  String get blockingBehaviorSoftBlockSubtitle =>
      'Trae Scolect al frente con opciones para minimizar, salir, posponer o desbloquear la aplicación.';

  @override
  String get blockingBehaviorHardBlockTitle => 'Bloqueo estricto';

  @override
  String get blockingBehaviorHardBlockSubtitle =>
      'Igual que el bloqueo suave, y también oculta inmediatamente la aplicación de tu pantalla.';

  @override
  String get blockingBehaviorNudgeNote =>
      'Nota: El bloqueo es un aviso, no un candado. Aún puedes volver a abrir la aplicación desde el Dock o la barra de tareas.';

  @override
  String get aboutUpdateChecking => 'Comprobando...';

  @override
  String get aboutUpdateCheckButton => 'Buscar actualizaciones';

  @override
  String get aboutUpdateCheckingProgress => 'Buscando actualizaciones...';

  @override
  String get aboutUpdateUpToDate => 'Estás al día';

  @override
  String get aboutUpdateFailed => 'No se pudieron buscar actualizaciones';

  @override
  String get aboutUpdateRetryPrompt =>
      'Toca \"Buscar actualizaciones\" para reintentar';

  @override
  String get aboutUpdateScheduled => 'Búsqueda de actualizaciones programada';

  @override
  String get updatePromptTitle => 'Actualización disponible';

  @override
  String updatePromptVersion(String version) {
    return 'Scolect $version está listo para instalarse.';
  }

  @override
  String get updatePromptWhatsNew => 'Novedades';

  @override
  String get updatePromptUpdateNow => 'Actualizar ahora';

  @override
  String get updatePromptLater => 'Más tarde';

  @override
  String get updatePromptDontShowAgain =>
      'No volver a mostrar hasta la próxima actualización';

  @override
  String get aboutOpenSettingsFailed =>
      'Error al abrir los Ajustes del sistema';

  @override
  String get onboardingWelcomeTitle => 'Bienvenido a Scolect';

  @override
  String get onboardingWelcomeDesc =>
      'Toma el control de tu tiempo. Scolect funciona silenciosamente en segundo plano, registrando cada aplicación, cada sesión y cada minuto.';

  @override
  String get onboardingEveryAppTitle => 'Cada aplicación, automáticamente';

  @override
  String get onboardingEveryAppDesc =>
      'Scolect detecta la aplicación en primer plano y registra cuánto tiempo pasas en cada una, sin iniciar temporizadores ni recordar nada.';

  @override
  String get onboardingSeeTimeTitle => 'Descubre en qué se va tu tiempo';

  @override
  String get onboardingSeeTimeDesc =>
      'Informes diarios y semanales intuitivos que te muestran tus aplicaciones más usadas, el tiempo total de pantalla y las tendencias de uso.';

  @override
  String get onboardingSmartLimitsTitle => 'Límites y alertas inteligentes';

  @override
  String get onboardingSmartLimitsDesc =>
      'Establece límites de tiempo diarios por aplicación o para el total de pantalla. Recibe avisos antes de alcanzar tus límites.';

  @override
  String get onboardingDeepFocusTitle => 'Modo de concentración profunda';

  @override
  String get onboardingDeepFocusDesc =>
      'Bloquea aplicaciones que distraen durante las sesiones Pomodoro. Intervalos de trabajo y descanso con sonidos ambientales para mantener el enfoque.';

  @override
  String get onboardingTrackBrowserTitle =>
      'Registra también el tiempo en el navegador';

  @override
  String get onboardingTrackBrowserDesc =>
      'Instala la extensión gratuita del navegador para registrar el tiempo en sitios web, no solo en apps nativas. Todo en un solo panel.';

  @override
  String get onboardingAllSetTitle => 'Todo listo';

  @override
  String get onboardingAllSetDesc =>
      'Scolect está listo para empezar. Tus datos se guardan exclusivamente en tu dispositivo: totalmente privados, sin subirse a ningún servidor.';

  @override
  String get onboardingGetStarted => 'Empezar';

  @override
  String get onboardingNext => 'Siguiente';

  @override
  String get onboardingGoToDashboard => 'Ir al panel de control';

  @override
  String get onboardingWorksInBrowserTitle =>
      'Funciona directamente en tu navegador';

  @override
  String get onboardingWorksInBrowserDesc =>
      'Registra la actividad web automáticamente mientras navegas. No necesitas la aplicación de escritorio para empezar.';

  @override
  String get onboardingUsageRightHereTitle => 'Tu uso, justo aquí';

  @override
  String get onboardingUsageRightHereDesc =>
      'Consulta informes diarios y semanales detallados del tiempo en cada sitio web con gráficos claros e intuitivos.';

  @override
  String get onboardingSyncWithDesktopTitle =>
      'Sincronizar con la app de escritorio';

  @override
  String get onboardingSyncWithDesktopDesc =>
      'Conéctate sin problemas con la aplicación de escritorio de Scolect para obtener análisis combinados de aplicaciones y sitios web.';

  @override
  String get onboarding100PrivateTitle => '100% privado';

  @override
  String get onboarding100PrivateDesc =>
      'Todos los datos de seguimiento se almacenan localmente en tu navegador y en tu equipo. Nada se envía a la nube.';

  @override
  String get onboardingBack => 'Atrás';

  @override
  String get onboardingSkip => 'Omitir';

  @override
  String get extAccessSectionTitle => 'Acceso de extensiones de navegador';

  @override
  String get extAccessRequireTitle => 'Requerir aprobación para navegadores';

  @override
  String get extAccessRequireDescription =>
      'Opcional. Al activarlo, cada extensión de navegador debe aprobarse aquí antes de sincronizar, para que otros programas en esta computadora no envíen datos a Scolect. Las versiones anteriores no pueden aprobarse y dejarán de sincronizarse hasta actualizarse.';

  @override
  String get extAccessPendingTitle => 'Esperando aprobación';

  @override
  String get extAccessPendingDescription =>
      'Estos navegadores solicitaron sincronizarse con Scolect.';

  @override
  String get extAccessApprovedTitle => 'Navegadores aprobados';

  @override
  String get extAccessNoneApproved =>
      'Aún no hay navegadores aprobados. Abre la extensión y aparecerá aquí.';

  @override
  String get extAccessApprove => 'Aprobar';

  @override
  String get extAccessDeny => 'Denegar';

  @override
  String get extAccessRevoke => 'Revocar';

  @override
  String get extAccessUnknownBrowser => 'Navegador desconocido';

  @override
  String get extAccessAllowDeniedAgain =>
      'Permitir que los navegadores denegados vuelvan a preguntar';

  @override
  String extAccessBlockedNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count intentos de sincronización no autorizados bloqueados desde el inicio',
      one:
          '1 intento de sincronización no autorizado bloqueado desde el inicio',
    );
    return '$_temp0';
  }

  @override
  String get extAccessBannerTitle =>
      'Un navegador quiere sincronizarse con Scolect';

  @override
  String extAccessBannerBody(String name) {
    return '$name está esperando tu aprobación.';
  }

  @override
  String get pfTitle => 'Filtros de privacidad';

  @override
  String get pfDescription =>
      'Mantén aplicaciones y sitios web seleccionados fuera de tus datos rastreados. Las reglas son expresiones regulares comparadas con nombres de aplicaciones y dominios web. El historial ya registrado no se modifica.';

  @override
  String get pfAddRule => 'Agregar regla';

  @override
  String get pfEditRule => 'Editar regla';

  @override
  String get pfNoRules => 'Aún no hay reglas.';

  @override
  String get pfPatternLabel => 'Patrón (expresión regular)';

  @override
  String get pfPatternHint => 'ej. bank|vault';

  @override
  String get pfAppliesTo => 'Se aplica a';

  @override
  String get pfTargetApps => 'Aplicaciones';

  @override
  String get pfTargetWebsites => 'Sitios web';

  @override
  String get pfTargetBoth => 'Aplicaciones y sitios web';

  @override
  String get pfActionLabel => 'Acción';

  @override
  String get pfActionExclude => 'No rastrear';

  @override
  String get pfActionRedact => 'Rastrear con otro nombre';

  @override
  String get pfReplacementLabel => 'Nombre para registrar en su lugar';

  @override
  String get pfReplacementHint => 'Redactado';

  @override
  String get pfErrorEmpty => 'Introduce un patrón.';

  @override
  String get pfErrorInvalid => 'Esta no es una expresión regular válida.';

  @override
  String get pfErrorTooLong =>
      'El patrón es demasiado largo (máximo 200 caracteres).';

  @override
  String get pfRuleSummaryExclude => 'No rastreado';

  @override
  String pfRuleSummaryRedact(String name) {
    return 'Registrado como \"$name\"';
  }

  @override
  String get crTitle => 'Reglas de categoría';

  @override
  String get crDescription =>
      'Clasifica aplicaciones en categorías automáticamente. La primera regla que coincida gana y tiene prioridad sobre la lista integrada. Los patrones son expresiones regulares comparadas con el nombre de la aplicación.';

  @override
  String get crCategoryLabel => 'Categoría';

  @override
  String get crCategoryHint => 'Elige una o escribe la tuya';

  @override
  String get crErrorCategory => 'Elige una categoría.';

  @override
  String get crApplyExisting => 'Aplicar a aplicaciones existentes';

  @override
  String crApplyResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplicaciones reclasificadas',
      one: '1 aplicación reclasificada',
      zero: 'No se necesitaron cambios en ninguna aplicación',
    );
    return '$_temp0';
  }

  @override
  String get crMoveUp => 'Subir';

  @override
  String get crMoveDown => 'Bajar';

  @override
  String get crHintTitle => 'Gran parte de tu tiempo no tiene categoría';

  @override
  String crHintBody(int percent, String apps) {
    return 'El $percent% de los últimos 7 días está en aplicaciones sin categoría, principalmente $apps. Una regla de categoría puede clasificarlas por ti.';
  }

  @override
  String get crHintAction => 'Agregar una regla';

  @override
  String get crHintDismiss => 'Descartar';

  @override
  String get wtSectionTitle => 'Títulos de ventana';

  @override
  String get wtToggleTitle => 'Registrar títulos de ventana';

  @override
  String get wtToggleDescription =>
      'Recuerda en qué ventanas pasas tiempo, como el título de un documento o página, muestreado aproximadamente una vez por minuto. Los títulos se quedan en este dispositivo, respetan tus filtros de privacidad y solo se guardan los 15 más largos por aplicación al día. Desactivado por defecto.';

  @override
  String get wtClearTitle => 'Eliminar títulos almacenados';

  @override
  String get wtClearDescription =>
      'Elimina todos los títulos de ventana registrados. Tus totales de uso no se verán afectados.';

  @override
  String get wtClearAction => 'Eliminar títulos';

  @override
  String wtCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Títulos eliminados de $count registros',
      one: 'Títulos eliminados de 1 registro',
      zero: 'No se encontraron títulos almacenados',
    );
    return '$_temp0';
  }

  @override
  String get wtTopWindows => 'Ventanas principales (últimos 7 días)';

  @override
  String get wtOther => 'Otras ventanas';

  @override
  String get insTitle => 'Perspectivas';

  @override
  String get insTrendsTitle => 'Esta semana vs semana pasada';

  @override
  String get insThisWeek => 'Esta semana';

  @override
  String get insLastWeek => 'Semana pasada';

  @override
  String get insByCategory => 'Por categoría';

  @override
  String get insBiggestChanges => 'Mayores cambios';

  @override
  String get insNoData => 'Aún no hay suficientes datos.';

  @override
  String get insHeatmapTitle => 'Actividad diaria, últimas 26 semanas';

  @override
  String insHeatmapTip(String date, String time) {
    return '$date: $time';
  }

  @override
  String get insLess => 'Menos';

  @override
  String get insMore => 'Más';

  @override
  String insLastWeekValue(String time) {
    return 'Última: $time';
  }

  @override
  String get insConsistency => 'Constancia';

  @override
  String insDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String insAvgPerActiveDay(String time) {
    return 'Promedio $time / día activo';
  }

  @override
  String get insSelectedDay => 'Día seleccionado';

  @override
  String insAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplicaciones',
      one: '1 aplicación',
    );
    return '$_temp0';
  }

  @override
  String get insIdle => 'Inactivo';

  @override
  String get insLive => 'EN VIVO';

  @override
  String insTodayValue(String time) {
    return 'Hoy: $time';
  }

  @override
  String insActiveDaysSummary(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días activos',
      one: '1 día activo',
    );
    return '$_temp0 · $time';
  }

  @override
  String insSelectedSummary(String date, String time) {
    return '$date · $time';
  }

  @override
  String insMatchingWindows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ventanas coincidentes',
      one: '1 ventana coincidente',
    );
    return '$_temp0';
  }

  @override
  String insShowingFirst(int shown, int total) {
    return 'Mostrando las primeras $shown de $total';
  }

  @override
  String get insHighlightsTitle => 'Destacados';

  @override
  String insHlWeekUp(int pct) {
    return 'El tiempo de pantalla aumentó un $pct% respecto a la semana pasada';
  }

  @override
  String insHlWeekDown(int pct) {
    return 'El tiempo de pantalla disminuyó un $pct% respecto a la semana pasada';
  }

  @override
  String insHlDriver(String app, String delta) {
    return '$app causó la mayor parte del cambio ($delta)';
  }

  @override
  String insHlStreakGoal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días consecutivos por debajo de tu límite diario',
      one: '1 día consecutivo por debajo de tu límite diario',
    );
    return '$_temp0';
  }

  @override
  String insHlStreakActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días consecutivos con actividad',
      one: '1 día consecutivo con actividad',
    );
    return '$_temp0';
  }

  @override
  String insHlPeak(String hour) {
    return 'Tu mayor actividad es alrededor de las $hour';
  }

  @override
  String insHlWeekday(String weekday) {
    return 'El $weekday es tu día más ocupado';
  }

  @override
  String insHlFocus(int pct) {
    return 'El $pct% de tu tiempo esta semana fue en apps productivas';
  }

  @override
  String insHlLate(String time) {
    return 'Pasaste $time a altas horas de la noche esta semana';
  }

  @override
  String get insPatternTitle => 'Momentos de mayor actividad';

  @override
  String get insPeakHour => 'Hora pico';

  @override
  String get insBusiestWeekday => 'Día más activo';

  @override
  String insAvgPerDay(String time) {
    return 'Promedio $time por día';
  }

  @override
  String get insRecordsTitle => 'Rachas y récords';

  @override
  String get insCurrentStreak => 'Racha actual';

  @override
  String get insLongestStreak => 'Racha más larga';

  @override
  String get insBusiestDay => 'Día más activo';

  @override
  String get insLightestDay => 'Día más ligero';

  @override
  String get insBusiestWeek => 'Semana más ocupada';

  @override
  String insStreakGoalNote(String time) {
    return 'Contando días por debajo de tu límite diario de $time.';
  }

  @override
  String get insStreakActiveNote =>
      'Contando días con cualquier actividad. Activa un límite general en Alertas y límites para contar días bajo un objetivo.';

  @override
  String insGoalProgress(int hit, int total) {
    return 'Bajo tu límite $hit de $total días en la última semana';
  }

  @override
  String get insFocusTitle => 'Enfoque frente al resto';

  @override
  String get insProductive => 'Productivo';

  @override
  String get insOtherApps => 'Todo lo demás';

  @override
  String insFocusShare(int pct) {
    return '$pct% productivo';
  }

  @override
  String get insHabitsTitle => 'Hábitos de uso';

  @override
  String get insAvgSession => 'Tiempo promedio por apertura';

  @override
  String get insOpensPerHour => 'Aperturas por hora activa';

  @override
  String get insLongestBlock => 'Tramo más largo';

  @override
  String insLongestBlockValue(String time, String app) {
    return '$time en $app';
  }

  @override
  String get insLateNight => 'Tarde en la noche (11 pm a 5 am)';

  @override
  String get insVsLastWeek => 'vs semana pasada';

  @override
  String get insAppTrendsTitle => 'Apps principales, últimas 4 semanas';

  @override
  String insWeeksAgo(int count) {
    return 'hace $count sem';
  }

  @override
  String get insTrackedVsLoggedTitle => 'Rastreado vs registrado';

  @override
  String get insTracked => 'Tiempo de app';

  @override
  String get insLogged => 'Registrado a mano';

  @override
  String get insNothingLogged => 'Nada registrado en los últimos 7 días.';

  @override
  String get insDevicesTitle => 'Por dispositivo';

  @override
  String get insTopWindowsTitle => 'Ventanas más usadas esta semana';

  @override
  String get insFirstApp => 'Primera app del día';

  @override
  String get insLastApp => 'Última app del día';

  @override
  String get insNow => 'Ahora';

  @override
  String get insStreakAtRecord => 'Estás en tu racha más larga';

  @override
  String insStreakToRecord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltan $count días más para superar tu récord',
      one: 'Falta 1 día más para superar tu récord',
    );
    return '$_temp0';
  }

  @override
  String get insTimelineTitle => 'Cronología del día';

  @override
  String get insTimelineOther => 'Otras aplicaciones';

  @override
  String get insTimelineEmpty => 'No hay actividad registrada para este día.';

  @override
  String get insPrevDay => 'Día anterior';

  @override
  String get insNextDay => 'Día siguiente';

  @override
  String get insSearchTitle => 'Buscar títulos de ventana';

  @override
  String get insSearchHint =>
      'Buscar nombres de documentos, páginas o proyectos';

  @override
  String get insSearchDisabled =>
      'Aún no se han registrado títulos de ventana. Puedes activar el registro en Configuración > Títulos de ventana.';

  @override
  String get insSearchNoResults =>
      'No se encontraron ventanas coincidentes en los últimos 30 días.';

  @override
  String get tlTitle => 'Registro de tiempo';

  @override
  String get tlHint => '¿En qué estás trabajando?';

  @override
  String get tlStart => 'Iniciar';

  @override
  String get tlStop => 'Detener';

  @override
  String get tlDiscard => 'Descartar';

  @override
  String get tlAddEntry => 'Agregar entrada';

  @override
  String get tlToday => 'Hoy';

  @override
  String get tlThisWeek => 'Esta semana';

  @override
  String get tlNothingToday => 'Nada registrado hoy.';

  @override
  String get tlDescription =>
      'Registra el tiempo que no se rastrea automáticamente, como reuniones o lectura. Se mantiene separado del tiempo de aplicaciones, para que nada se cuente dos veces.';

  @override
  String get tlDurationLabel => 'Duración';

  @override
  String get tlHours => 'horas';

  @override
  String get tlMinutes => 'minutos';

  @override
  String get tlDateLabel => 'Fecha';

  @override
  String get tlErrorLabel => 'Introduce en qué trabajaste.';

  @override
  String get tlErrorDuration => 'Introduce una duración mayor a cero.';

  @override
  String get clTitle => 'Límites de categoría';

  @override
  String get clDescription =>
      'Recibe una alerta cuando el tiempo combinado en una categoría supere un límite diario. Son solo alertas; las aplicaciones no se bloquean.';

  @override
  String get clAdd => 'Agregar límite';

  @override
  String get clEdit => 'Editar límite';

  @override
  String get clLimitLabel => 'Límite diario';

  @override
  String get clErrorLimit => 'Introduce un límite mayor a cero.';

  @override
  String get clErrorCategory => 'Elige una categoría.';

  @override
  String get clActionLabel => 'Al alcanzar el límite';

  @override
  String get clActionAlert => 'Solo avisar';

  @override
  String get clActionSoft => 'Bloqueo suave (se puede descartar)';

  @override
  String get clActionHard => 'Bloqueo estricto';

  @override
  String get clExcludedLabel => 'Aplicaciones excluidas';

  @override
  String get clExcludedAdd => 'Excluir una aplicación de este límite';

  @override
  String get clExcludedHint =>
      'Estas aplicaciones no cuentan para este límite y nunca se bloquean por él.';

  @override
  String get cvTitle => 'Visibilidad de categorías';

  @override
  String get cvDescription =>
      'Haz que todas las aplicaciones y sitios de una categoría sean privados u ocultos. Los elementos privados solo se muestran con el modo privado desbloqueado. Los ocultos no se muestran ni se registran. Tus ajustes por elemento se conservan, así que volver a Normal lo restaura todo.';

  @override
  String get cvNormal => 'Normal';

  @override
  String get cvPrivate => 'Privada';

  @override
  String get cvHidden => 'Oculta';

  @override
  String get cvAdd => 'Añadir categoría';

  @override
  String get ddTitle => 'Resumen diario';

  @override
  String get ddToggleTitle => 'Resumen diario';

  @override
  String get ddToggleDescription =>
      'Una notificación con el resumen de tu día una vez pasada la hora elegida. Las aplicaciones privadas quedan excluidas.';

  @override
  String get ddHourLabel => 'Enviar después de';

  @override
  String get dsTitle => 'Sincronización de dispositivos';

  @override
  String get dsDescription =>
      'Comparte tu uso con tus otras computadoras a través de una carpeta que Dropbox, iCloud Drive o Syncthing ya mantenga sincronizada. Cada dispositivo escribe solo su propio archivo, y los datos de otros dispositivos se muestran en Perspectivas sin mezclarse con los tuyos. Las aplicaciones privadas, sitios web y títulos de ventana nunca se comparten. Al desactivar la sincronización, se elimina el archivo de este dispositivo de la carpeta.';

  @override
  String get dsToggle => 'Sincronizar mediante una carpeta';

  @override
  String get dsFolder => 'Carpeta de sincronización';

  @override
  String get dsNoFolder => 'Ninguna carpeta elegida';

  @override
  String get dsChooseFolder => 'Elegir carpeta';

  @override
  String get dsDeviceName => 'Nombre de este dispositivo';

  @override
  String get dsSyncNow => 'Sincronizar ahora';

  @override
  String get dsNeverSynced => 'Aún no sincronizado';

  @override
  String dsLastSynced(String time) {
    return 'Última sincronización $time';
  }

  @override
  String get dsOtherDevices => 'Otros dispositivos';

  @override
  String get dsNoOthers =>
      'Aún no se encontraron otros dispositivos. Activa la sincronización en tu otra computadora y elige la misma carpeta.';

  @override
  String dsPeerUpdated(String name, String time) {
    return '$name · actualizado $time';
  }

  @override
  String dsError(String error) {
    return 'Problema de sincronización: $error';
  }

  @override
  String get insThisDevice => 'Este dispositivo';

  @override
  String get insAllDevices => 'Todos los dispositivos';

  @override
  String insTimelineUnplaced(String time) {
    return '$time de este día no se muestra arriba porque no se registró una hora del día.';
  }

  @override
  String get mcpEnableTitle => 'Permitir que asistentes de IA se conecten';

  @override
  String mcpStatusError(String error) {
    return 'No se pudo iniciar: $error';
  }

  @override
  String get mcpPortTitle => 'Puerto';

  @override
  String get mcpPortDescription =>
      'Los asistentes se conectan a este puerto. Cámbialo si otro programa ya lo usa.';

  @override
  String get mcpPickFreePort => 'Elegir un puerto libre';

  @override
  String get mcpAutoOffTitle => 'Apagar automáticamente';

  @override
  String get mcpAutoOffDescription =>
      'Apaga el servidor pasado un tiempo para que no quede activo por descuido.';

  @override
  String get mcpAutoOffNever => 'Nunca';

  @override
  String get mcpAutoOff30m => 'Tras 30 minutos';

  @override
  String get mcpAutoOff1h => 'Tras 1 hora';

  @override
  String get mcpAutoOff8h => 'Tras 8 horas';

  @override
  String get mcpClientsTitle => 'Asistentes';

  @override
  String get mcpClientsEmpty =>
      'Aún no hay asistentes. Añade uno para obtener un token de conexión.';

  @override
  String get mcpAddClient => 'Añadir asistente';

  @override
  String mcpClientLastUsed(String when) {
    return 'Último uso: $when';
  }

  @override
  String get mcpClientNeverUsed => 'Nunca usado';

  @override
  String get mcpClientLimitReached => 'Puedes añadir hasta 10 asistentes.';

  @override
  String get mcpRevoke => 'Revocar';

  @override
  String get mcpNewToken => 'Nuevo token';

  @override
  String get mcpCreate => 'Crear';

  @override
  String get mcpCancel => 'Cancelar';

  @override
  String get mcpDone => 'Listo';

  @override
  String get mcpCopy => 'Copiar';

  @override
  String get mcpCopied => 'Copiado';

  @override
  String get mcpScopeRangeTitle => 'Historial';

  @override
  String get mcpScopeRangeDescription =>
      'Hasta dónde pueden mirar atrás los asistentes.';

  @override
  String get mcpRange7 => 'Últimos 7 días';

  @override
  String get mcpRange30 => 'Últimos 30 días';

  @override
  String get mcpRange90 => 'Últimos 90 días';

  @override
  String get mcpRange365 => 'Último año';

  @override
  String get mcpRangeAll => 'Todo el historial';

  @override
  String get mcpScopeApps => 'Uso de aplicaciones';

  @override
  String get mcpScopeWebsites => 'Uso de sitios web';

  @override
  String get mcpScopeFocus => 'Sesiones de enfoque';

  @override
  String get mcpScopeLimits => 'Límites';

  @override
  String get mcpScopeTitles => 'Títulos de ventana';

  @override
  String get mcpScopeTitlesDescription =>
      'Los títulos pueden contener texto privado. Requiere activar el seguimiento de títulos de ventana.';

  @override
  String get mcpScopeHidden => 'Elementos ocultos';

  @override
  String get mcpScopeHiddenDescription =>
      'Incluir apps y sitios que ocultaste de tus listas.';

  @override
  String get mcpPrivateNote =>
      'Los elementos que marcaste como privados nunca se comparten con los asistentes.';

  @override
  String get mcpToolsTitle => 'Herramientas';

  @override
  String get mcpToolsDescription =>
      'Desactiva las herramientas que no quieras que usen los asistentes. Las desactivadas quedan ocultas para ellos.';

  @override
  String get mcpActivityTitle => 'Actividad reciente';

  @override
  String get mcpActivityEmpty => 'Aún no hay solicitudes.';

  @override
  String get mcpActivityClear => 'Borrar';

  @override
  String get mcpActivityKeep => 'Guardar un registro de actividad';

  @override
  String get mcpConnectDescription =>
      'Elige un asistente y copia los ajustes de tu herramienta.';

  @override
  String get mcpConnectCodex => 'Codex (config.toml)';

  @override
  String get mcpConnectClaudeCode => 'Claude Code (terminal)';

  @override
  String get mcpConnectGeneric => 'Otros clientes (JSON)';

  @override
  String get mcpConnectDesktopNote =>
      'Claude Desktop no puede acceder a servidores locales por URL, así que usa una pequeña extensión. Guárdala, abre el archivo para instalarla y pega un token cuando se te pida.';

  @override
  String get mcpToolStateOff => 'Desactivada';

  @override
  String get mcpToolStateAsk => 'Preguntarme';

  @override
  String get mcpToolStateOn => 'Permitir';

  @override
  String get mcpToolsWriteTitle => 'Herramientas que hacen cambios';

  @override
  String get mcpChangesTitle => 'Cambios hechos por asistentes';

  @override
  String get mcpChangesEmpty => 'Aún no hay cambios.';

  @override
  String get mcpUndo => 'Deshacer';

  @override
  String get mcpUndone => 'Deshecho';

  @override
  String get mcpApprovalTitle => 'Un asistente quiere hacer un cambio';

  @override
  String mcpApprovalFrom(String client) {
    return 'De $client';
  }

  @override
  String get mcpApprovalAllowOnce => 'Permitir una vez';

  @override
  String get mcpApprovalAllowSession => 'Permitir 30 minutos';

  @override
  String get mcpApprovalDeny => 'Denegar';

  @override
  String get mcpOriginsTitle => 'Orígenes web permitidos';

  @override
  String get mcpOriginsDescription =>
      'Avanzado. Las páginas web están bloqueadas por defecto. Añade un origen como https://example.com solo si una herramienta basada en navegador debe conectarse.';

  @override
  String get mcpOriginsInvalid =>
      'Usa orígenes como https://example.com, separados por comas.';

  @override
  String get mcpBundleSave => 'Guardar extensión de Claude Desktop';

  @override
  String mcpBundleSaved(String path) {
    return 'Guardado en $path';
  }

  @override
  String mcpBundleFailed(String error) {
    return 'No se pudo guardar la extensión: $error';
  }

  @override
  String mcpChangeLimit(String name, String limit, String previous) {
    return 'Establecer el límite diario de «$name» en $limit (ahora: $previous)';
  }

  @override
  String mcpChangeOverall(String limit, String previous) {
    return 'Establecer el límite diario total en $limit (ahora: $previous)';
  }

  @override
  String mcpChangeCategory(String name, String from, String to) {
    return 'Mover «$name» de «$from» a «$to»';
  }

  @override
  String mcpChangeRule(String text, String category) {
    return 'Añadir una regla: las apps que contengan «$text» van a «$category»';
  }

  @override
  String get mcpChangeFocusStart => 'Iniciar una sesión de enfoque';

  @override
  String get mcpChangeFocusPause => 'Pausar el temporizador de enfoque';

  @override
  String get mcpChangeFocusResume => 'Reanudar el temporizador de enfoque';

  @override
  String get mcpChangeFocusStop =>
      'Detener la sesión de enfoque (se reiniciará el progreso)';

  @override
  String get mcpUndoStaleLimit =>
      'El límite se cambió de nuevo desde entonces, así que se dejó como está.';

  @override
  String get mcpUndoStaleCategory =>
      'La categoría se cambió de nuevo desde entonces, así que se dejó como está.';

  @override
  String get mcpUndoRuleGone => 'La regla ya se había eliminado.';

  @override
  String get mcpUndoFailed => 'No se pudo deshacer este cambio.';

  @override
  String get mcpToolGetServerInfo => 'Información de acceso';

  @override
  String get mcpToolGetScreenTimeSummary => 'Resumen del tiempo de pantalla';

  @override
  String get mcpToolGetDailyTotals => 'Totales diarios';

  @override
  String get mcpToolGetTopApps => 'Apps más usadas';

  @override
  String get mcpToolGetAppDetails => 'Detalles de la app';

  @override
  String get mcpToolGetTopWebsites => 'Sitios más visitados';

  @override
  String get mcpToolGetWebsiteDetails => 'Detalles del sitio';

  @override
  String get mcpToolGetCategoryBreakdown => 'Desglose por categoría';

  @override
  String get mcpToolComparePeriods => 'Comparar con el periodo anterior';

  @override
  String get mcpToolGetLimitsStatus => 'Estado de los límites';

  @override
  String get mcpToolGetFocusStats => 'Estadísticas de enfoque';

  @override
  String get mcpToolListCategories => 'Categorías';

  @override
  String get mcpToolGetWindowTitles => 'Títulos de ventana';

  @override
  String get mcpToolSetAppLimit => 'Establecer el límite de una app';

  @override
  String get mcpToolSetSiteLimit => 'Establecer el límite de un sitio';

  @override
  String get mcpToolSetOverallLimit => 'Establecer el límite diario total';

  @override
  String get mcpToolSetCategory => 'Cambiar una categoría';

  @override
  String get mcpToolAddCategoryRule => 'Añadir una regla de categoría';

  @override
  String get mcpToolControlFocus => 'Controlar el temporizador de enfoque';

  @override
  String get mcpToolListBrowsers => 'Navegadores';

  @override
  String get mcpToolGetUsagePatterns => 'Patrones de uso';

  @override
  String get mcpToolGetFocusStatus => 'Estado del temporizador de enfoque';

  @override
  String get mcpToolListCategoryRules => 'Reglas de categoría';

  @override
  String mcpChangeHide(String name) {
    return 'Ocultar «$name» de tus listas';
  }

  @override
  String get mcpUndoStaleVisibility =>
      'Ya no está oculto, así que no se cambió nada.';

  @override
  String get mcpToolGetStreaks => 'Rachas';

  @override
  String get mcpToolHideItem => 'Ocultar una app o sitio';

  @override
  String get mcpToolSearchItems => 'Buscar aplicaciones y sitios web';

  @override
  String get mcpToolGetAlertSettings => 'Ajustes de alertas';

  @override
  String get mcpToolExportUsageCsv => 'Exportar el uso como CSV';

  @override
  String get mcpToolListCategoryLimits => 'Límites por categoría';

  @override
  String get mcpToolGetCategoryVisibility => 'Visibilidad de categorías';

  @override
  String get mcpToolListPrivacyFilters => 'Filtros de privacidad';

  @override
  String get mcpToolGetTrackingSettings => 'Ajustes de seguimiento';

  @override
  String get mcpToolGetFocusSettings => 'Ajustes de enfoque';

  @override
  String get mcpToolGetDailyDigest => 'Resumen diario';

  @override
  String get mcpToolGetInsights => 'Perspectivas';

  @override
  String get mcpToolGetHabitProfile => 'Perfil de hábitos';

  @override
  String get mcpToolGetWeeklyStory => 'Historia semanal';

  @override
  String get mcpToolGetManualLog => 'Registro manual de tiempo';

  @override
  String get mcpToolListDevices => 'Otros dispositivos';

  @override
  String get mcpToolGetDeviceUsage => 'Uso en otros dispositivos';

  @override
  String get mcpToolGetExtensionStatus =>
      'Estado de la extensión del navegador';

  @override
  String get mcpToolListBlockedSites => 'Sitios bloqueados';

  @override
  String get mcpToolSetCategoryLimit => 'Fijar un límite de categoría';

  @override
  String get mcpToolDeleteCategoryLimit => 'Quitar un límite de categoría';

  @override
  String get mcpToolExcludeFromCategoryLimit =>
      'Excluir una aplicación de un límite de categoría';

  @override
  String get mcpToolAddManualEntry => 'Registrar tiempo manualmente';

  @override
  String get mcpToolDeleteManualEntry =>
      'Eliminar una entrada de tiempo manual';

  @override
  String get mcpToolStartStopwatch => 'Iniciar el cronómetro';

  @override
  String get mcpToolStopStopwatch => 'Detener el cronómetro';

  @override
  String get mcpToolSetFocusSettings => 'Cambiar ajustes de enfoque';

  @override
  String get mcpToolSetAlertSettings => 'Cambiar ajustes de alertas';

  @override
  String get mcpToolSetNotificationTypes => 'Cambiar tipos de notificación';

  @override
  String get mcpToolSetDailyDigest => 'Cambiar el resumen diario';

  @override
  String get mcpToolUpdateCategoryRule => 'Editar una regla de categoría';

  @override
  String get mcpToolDeleteCategoryRule => 'Eliminar una regla de categoría';

  @override
  String get mcpToolMoveCategoryRule => 'Reordenar una regla de categoría';

  @override
  String get mcpToolCreateCategory => 'Crear una categoría';

  @override
  String get mcpToolRenameItem => 'Renombrar una aplicación o sitio web';

  @override
  String get mcpToolSetCategoryVisibility =>
      'Hacer una categoría privada u oculta';

  @override
  String get mcpToolMarkPrivate => 'Marcar una aplicación o sitio como privado';

  @override
  String get mcpToolRenameBrowser => 'Renombrar un navegador';

  @override
  String get mcpToolDismissInsight => 'Descartar una perspectiva';

  @override
  String get mcpToolSetBlockingBehavior =>
      'Elegir qué ocurre al llegar a un límite';

  @override
  String get mcpToolSetIdleTimeout => 'Fijar el tiempo de inactividad';

  @override
  String mcpChangeCatLimit(String category, String limit, String previous) {
    return 'Fijar un límite de $limit al día para la categoría «$category» (ahora: $previous)';
  }

  @override
  String mcpChangeCatLimitSoft(String category, String limit, String previous) {
    return 'Fijar un límite flexible de $limit al día para la categoría «$category» (una superposición que puedes cerrar; ahora: $previous)';
  }

  @override
  String mcpChangeCatLimitDelete(String category) {
    return 'Quitar el límite diario de la categoría «$category»';
  }

  @override
  String mcpChangeCatLimitExclude(String name, String category) {
    return 'Excluir «$name» del límite de la categoría «$category»';
  }

  @override
  String mcpChangeCatLimitInclude(String name, String category) {
    return 'Incluir de nuevo «$name» en el límite de la categoría «$category»';
  }

  @override
  String mcpChangeManualAdd(String minutes, String label) {
    return 'Registrar $minutes como «$label» en el registro manual de tiempo';
  }

  @override
  String mcpChangeManualDelete(String label) {
    return 'Eliminar la entrada de tiempo manual «$label»';
  }

  @override
  String mcpChangeStopwatchStart(String label) {
    return 'Iniciar el cronómetro para «$label»';
  }

  @override
  String mcpChangeStopwatchStop(String label) {
    return 'Detener el cronómetro «$label» y registrar el tiempo';
  }

  @override
  String mcpChangeFocusSettings(String details) {
    return 'Cambiar ajustes de enfoque: $details';
  }

  @override
  String mcpChangeAlertSettings(String details) {
    return 'Cambiar ajustes de alertas: $details';
  }

  @override
  String mcpChangeNotificationTypes(String details) {
    return 'Cambiar notificaciones: $details';
  }

  @override
  String mcpChangeDigestSet(String hour) {
    return 'Activar el resumen diario a las $hour';
  }

  @override
  String get mcpChangeDigestOff => 'Desactivar el resumen diario';

  @override
  String mcpChangeIdle(String seconds) {
    return 'Considerarme inactivo tras $seconds sin actividad';
  }

  @override
  String get mcpChangeBlockingSoft =>
      'Al llegar a un límite, mostrar una superposición que se pueda cerrar';

  @override
  String get mcpChangeBlockingNone =>
      'Al llegar a un límite, solo recordármelo';

  @override
  String mcpChangeRuleUpdate(String text, String category) {
    return 'Cambiar la regla de categoría de «$text»: ahora va a «$category»';
  }

  @override
  String mcpChangeRuleEnable(String text) {
    return 'Activar la regla de categoría de «$text»';
  }

  @override
  String mcpChangeRuleDisable(String text) {
    return 'Desactivar la regla de categoría de «$text»';
  }

  @override
  String mcpChangeRuleDelete(String text) {
    return 'Eliminar la regla de categoría de «$text»';
  }

  @override
  String mcpChangeRuleMove(String text, String position) {
    return 'Mover la regla de categoría de «$text» a la posición $position';
  }

  @override
  String mcpChangeCategoryCreate(String name) {
    return 'Crear la categoría «$name»';
  }

  @override
  String mcpChangeItemRename(String name, String newName) {
    return 'Renombrar «$name» a «$newName»';
  }

  @override
  String mcpChangeVisibilityPrivate(String category) {
    return 'Hacer privada la categoría «$category»';
  }

  @override
  String mcpChangeVisibilityHidden(String category) {
    return 'Ocultar la categoría «$category»';
  }

  @override
  String mcpChangeMarkPrivate(String name) {
    return 'Marcar «$name» como privado';
  }

  @override
  String mcpChangeBrowserRename(String oldName, String newName) {
    return 'Renombrar el navegador «$oldName» a «$newName»';
  }

  @override
  String mcpChangeInsightDismiss(String title) {
    return 'Descartar la perspectiva «$title»';
  }

  @override
  String get mcpChangeFocusShortBreak => 'Iniciar un descanso corto';

  @override
  String get mcpChangeFocusLongBreak => 'Iniciar un descanso largo';

  @override
  String get mcpUndoStaleValue =>
      'Se cambió desde entonces, así que no se revirtió nada.';

  @override
  String get mcpScopeManual => 'Registro manual de tiempo';

  @override
  String get mcpScopeManualDescription =>
      'Etiquetas que escribiste para el tiempo que registraste tú mismo. Desactivado por defecto.';

  @override
  String get mcpScopeDevices => 'Otros dispositivos';

  @override
  String get mcpScopeDevicesDescription =>
      'Uso que tus otros equipos comparten mediante la sincronización de dispositivos. Desactivado por defecto.';

  @override
  String get mcpCompactToolsTitle => 'Lista de herramientas compacta';

  @override
  String get mcpCompactToolsDescription =>
      'Muestra a los asistentes una lista corta de grupos de herramientas en lugar de todas, lo que ahorra mucho contexto. Ellos buscan las que necesitan. Desactívala si tu asistente tiene problemas para encontrar herramientas.';

  @override
  String mcpRevokeConfirmTitle(String client) {
    return '¿Quitar $client?';
  }

  @override
  String mcpRevokeConfirmBody(String client) {
    return '$client pierde el acceso de inmediato y su token deja de funcionar.';
  }

  @override
  String mcpNewTokenConfirmTitle(String client) {
    return '¿Crear un token nuevo para $client?';
  }

  @override
  String mcpNewTokenConfirmBody(String client) {
    return 'El token actual deja de funcionar al instante. Tendrás que darle el nuevo a $client.';
  }

  @override
  String mcpApprovalCountdown(int seconds) {
    return 'Caduca en $seconds s';
  }

  @override
  String mcpApprovalQueue(int current, int total) {
    return 'Solicitud $current de $total';
  }

  @override
  String get mcpApprovalSessionNote =>
      '«Permitir durante 30 minutos» cubre solo este tipo de cambio de este asistente.';

  @override
  String get mcpApprovalCareful =>
      'Esto cambia cómo funcionan los límites, el bloqueo, el seguimiento o la privacidad. Revísalo con cuidado.';

  @override
  String get mcpToolOffByDefault =>
      'Empieza desactivada porque cambia cómo funcionan los límites, el seguimiento o la privacidad.';

  @override
  String get mcpToolNeedsScope =>
      'No disponible mientras su acceso a datos de arriba esté desactivado.';

  @override
  String get mcpToolsSearch => 'Buscar herramientas';

  @override
  String get mcpToolsNoMatch => 'Ninguna herramienta coincide.';

  @override
  String get mcpPortInvalid => 'Introduce un puerto entre 1024 y 65535.';

  @override
  String get mcpPortChangeNote =>
      'Cambiar el puerto desconecta a los asistentes. Después, actualiza su configuración de conexión.';

  @override
  String get mcpShowMore => 'Mostrar más';

  @override
  String get mcpShowFewer => 'Mostrar menos';

  @override
  String get mcpChangesDescription =>
      'Los cambios se pueden deshacer aquí durante 7 días.';

  @override
  String get mcpCatOverview => 'Resumen e informes';

  @override
  String get mcpCatApps => 'Aplicaciones';

  @override
  String get mcpCatWebsites => 'Sitios web y navegadores';

  @override
  String get mcpCatLimits => 'Límites y alertas';

  @override
  String get mcpCatFocus => 'Temporizador de enfoque';

  @override
  String get mcpCatOrganize => 'Categorías y nombres';

  @override
  String get mcpCatPrivacy => 'Privacidad';

  @override
  String get mcpCatInsights => 'Perspectivas';

  @override
  String get mcpCatTimeLog => 'Registro de tiempo manual';

  @override
  String get mcpCatDevices => 'Otros dispositivos';

  @override
  String get mcpCatTracking => 'Seguimiento';

  @override
  String get mcpConnectTokenHint =>
      'Elige un asistente y su token se rellena abajo, listo para copiar. Los asistentes creados antes de esta actualización necesitan primero un token nuevo.';

  @override
  String get mcpShowToken => 'Mostrar token';

  @override
  String get mcpConnectChoose => 'Asistente a rellenar';

  @override
  String get mcpConnectPlaceholder => 'Marcador (sin token)';

  @override
  String get aiButtonLabel => 'Asistente';

  @override
  String get aiButtonTooltip => 'Abrir el asistente de IA';

  @override
  String get aiPageTitle => 'Asistente';

  @override
  String get aiNewChat => 'Nuevo chat';

  @override
  String get aiHistory => 'Chats';

  @override
  String get aiSettingsButton => 'Ajustes de IA';

  @override
  String get aiChangeModel => 'Cambiar de modelo';

  @override
  String get aiGreeting => '¿Qué quieres revisar?';

  @override
  String get aiGreetingSub =>
      'Pregunta sobre tu tiempo de pantalla. El asistente lee tu uso y, solo con tu aprobación, cambia límites y ajustes.';

  @override
  String get aiStarterWeekTitle => '¿Cómo fue mi semana?';

  @override
  String get aiStarterWeekArea => 'Resumen';

  @override
  String get aiStarterWeekPrompt =>
      'Hazme un breve repaso de mi tiempo de pantalla de esta semana: el total, mis apps y sitios web principales y cómo se compara con la semana pasada.';

  @override
  String get aiStarterDistractTitle => '¿Qué me distrae más?';

  @override
  String get aiStarterDistractArea => 'Apps y sitios web';

  @override
  String get aiStarterDistractPrompt =>
      '¿Qué apps y sitios web me quitan más tiempo sin ser productivos? Muestra las cifras y señala patrones, como la hora del día.';

  @override
  String get aiStarterLimitsTitle => 'Sugerir límites saludables';

  @override
  String get aiStarterLimitsArea => 'Límites';

  @override
  String get aiStarterLimitsPrompt =>
      'Mira mi uso reciente y sugiere límites diarios razonables para las apps y sitios web donde paso más tiempo. Explica cada uno y pregúntame antes de configurar nada.';

  @override
  String get aiStarterFocusTitle => 'Planificar mi tiempo de concentración';

  @override
  String get aiStarterFocusArea => 'Concentración';

  @override
  String get aiStarterFocusPrompt =>
      'Según cuándo suelo estar más activo y qué me distrae, sugiere un horario de concentración para mañana.';

  @override
  String get aiComposerHint => 'Pregunta sobre tu tiempo de pantalla…';

  @override
  String get aiSend => 'Enviar';

  @override
  String get aiStop => 'Detener';

  @override
  String aiPrivacyRemote(String provider) {
    return 'Las respuestas vienen de $provider. Los datos de tiempo de pantalla que lee el asistente se le envían.';
  }

  @override
  String get aiPrivacyLocal =>
      'Se ejecuta en este equipo. No se envía nada por internet.';

  @override
  String get aiSetupTitle => 'Conecta un modelo';

  @override
  String get aiSetupBody =>
      'Añade tu propia clave de API o usa un modelo que se ejecute en este equipo. No se envía nada hasta que lo hagas.';

  @override
  String get aiSetupAdd => 'Añadir un proveedor';

  @override
  String get aiSetupLocal => 'Usar un modelo local';

  @override
  String get aiSetupLocalMissing =>
      'No se encontró ningún servidor de modelos local en localhost:11434. Inicia Ollama o añade un proveedor manualmente.';

  @override
  String aiSetupLocalFound(int count) {
    return 'Se encontró Ollama con $count modelos.';
  }

  @override
  String get aiNoModelTitle => 'Elige un modelo';

  @override
  String get aiNoModelBody =>
      'Este proveedor aún no tiene un modelo seleccionado. Abre los ajustes de IA y obtén o añade un modelo.';

  @override
  String aiConsentTitle(String provider) {
    return '¿Enviar tus datos a $provider?';
  }

  @override
  String aiConsentBody(String provider) {
    return 'Para responder, el asistente envía lo que lee (como nombres de apps y sitios web y el tiempo dedicado) a $provider. Los elementos privados y ocultos nunca se incluyen. Tú decides qué puede leer en los ajustes de IA.';
  }

  @override
  String get aiConsentAllow => 'Permitir';

  @override
  String get aiConsentReview => 'Revisar lo que puede leer';

  @override
  String aiSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pasos',
      one: '1 paso',
    );
    return '$_temp0';
  }

  @override
  String get aiStepDenied => 'Rechazado';

  @override
  String get aiStepFailed => 'Falló';

  @override
  String aiStepRunning(String tool) {
    return 'Ejecutando $tool…';
  }

  @override
  String get aiThinking => 'Pensando…';

  @override
  String get aiCopy => 'Copiar';

  @override
  String get aiCopied => 'Copiado';

  @override
  String get aiRegenerate => 'Intentar de nuevo';

  @override
  String get aiEditMessage => 'Editar';

  @override
  String get aiEditSend => 'Enviar de nuevo';

  @override
  String get aiCancel => 'Cancelar';

  @override
  String get aiCutOff => 'Esta respuesta se cortó.';

  @override
  String get aiStoppedNote => 'Detenido.';

  @override
  String get aiChangesNotUndone =>
      'Los cambios que el asistente ya hizo no se deshacen. Puedes deshacerlos en los ajustes de IA.';

  @override
  String get aiRetry => 'Reintentar';

  @override
  String aiRetrying(int seconds) {
    return 'Reintentando en $seconds s…';
  }

  @override
  String get aiToolsUnsupported =>
      'Este modelo no puede usar herramientas, así que puede conversar pero no leer tus datos. Elige otro modelo para eso.';

  @override
  String get aiErrAuth =>
      'Se rechazó la clave. Revisa la clave de API en los ajustes de IA.';

  @override
  String get aiErrRate =>
      'Demasiadas solicitudes o sin crédito. Inténtalo más tarde.';

  @override
  String get aiErrNotFound =>
      'No se encontró la dirección o el modelo. Revísalos en los ajustes de IA.';

  @override
  String get aiErrContext =>
      'Esta conversación es demasiado larga para el modelo. Empieza un chat nuevo.';

  @override
  String aiErrBad(String detail) {
    return 'El proveedor rechazó la solicitud: $detail';
  }

  @override
  String get aiErrServer =>
      'El proveedor tuvo un problema. Inténtalo de nuevo en un momento.';

  @override
  String get aiErrNetwork =>
      'No se pudo conectar con el proveedor. Revisa tu conexión y la dirección.';

  @override
  String get aiErrMalformed =>
      'El proveedor envió una respuesta que no se pudo leer.';

  @override
  String get aiErrFiltered => 'El modelo se negó a responder.';

  @override
  String get aiApprovalTitle => 'El asistente quiere hacer un cambio';

  @override
  String get aiHistoryEmpty => 'Aún no hay chats guardados.';

  @override
  String get aiHistoryOff =>
      'Los chats no se están guardando. Puedes activarlo en los ajustes de IA.';

  @override
  String get aiHistorySearch => 'Buscar chats';

  @override
  String get aiHistoryRename => 'Renombrar';

  @override
  String get aiHistoryDelete => 'Eliminar';

  @override
  String get aiDeleteChatTitle => '¿Eliminar este chat?';

  @override
  String get aiDeleteChatBody =>
      'Se elimina de este dispositivo y no se puede recuperar.';

  @override
  String get aiUntitledChat => 'Nuevo chat';

  @override
  String get aiSettingsTitle => 'Ajustes de IA';

  @override
  String get aiSettingsBack => 'Volver al chat';

  @override
  String get aiTabProviders => 'Proveedores';

  @override
  String get aiTabAssistant => 'Asistente';

  @override
  String get aiTabAccess => 'Acceso a datos';

  @override
  String get aiTabTools => 'Herramientas';

  @override
  String get aiTabMcp => 'Servidor MCP';

  @override
  String get aiProvidersIntro =>
      'Usa tu propia cuenta con cualquier proveedor. Las claves se quedan en este dispositivo.';

  @override
  String get aiProvidersEmpty => 'Aún no hay proveedores.';

  @override
  String get aiAddProvider => 'Añadir un proveedor';

  @override
  String get aiEditProvider => 'Editar';

  @override
  String get aiProviderPreset => 'Proveedor';

  @override
  String get aiProviderName => 'Nombre';

  @override
  String get aiProviderType => 'Tipo de API';

  @override
  String get aiTypeOpenai => 'Compatible con OpenAI';

  @override
  String get aiTypeAnthropic => 'Anthropic';

  @override
  String get aiTypeGoogle => 'Google Gemini';

  @override
  String get aiProviderUrl => 'Dirección';

  @override
  String get aiProviderUrlInvalid =>
      'Escribe una dirección completa, como https://api.example.com/v1';

  @override
  String aiProviderFinalUrl(String url) {
    return 'Las solicitudes van a: $url';
  }

  @override
  String get aiProviderPlainHttp =>
      'Esta dirección no está cifrada. Úsala solo para un programa de este equipo o una red de confianza.';

  @override
  String get aiProviderKey => 'Clave de API';

  @override
  String get aiProviderKeySaved =>
      'Hay una clave guardada. Escribe una nueva para reemplazarla.';

  @override
  String get aiProviderKeyNone => 'Este proveedor no necesita clave.';

  @override
  String get aiProviderGetKey => 'Obtener una clave';

  @override
  String get aiProviderKeyChangedNote =>
      'Cambiar la dirección elimina la clave guardada, para que nunca se envíe a otro servidor.';

  @override
  String get aiProviderKeyFailed =>
      'Este equipo no pudo guardar la clave de forma segura, así que no se guardó nada.';

  @override
  String get aiProviderTest => 'Probar conexión';

  @override
  String get aiProviderTestOk => 'Conectado.';

  @override
  String get aiProviderFetchModels => 'Obtener modelos';

  @override
  String aiProviderFetched(int count) {
    return 'Se encontraron $count modelos.';
  }

  @override
  String get aiProviderModels => 'Modelos en el chat';

  @override
  String get aiProviderModelsHint =>
      'Marca los modelos que quieras poder elegir en el chat.';

  @override
  String get aiProviderNoModelList =>
      'Este servicio no listó sus modelos. Añade uno por nombre abajo.';

  @override
  String get aiProviderAddModel => 'Añadir un modelo por nombre';

  @override
  String get aiProviderAddModelHint => 'Nombre del modelo';

  @override
  String get aiProviderDefault => 'Predeterminado';

  @override
  String get aiProviderLocalBadge => 'En este equipo';

  @override
  String get aiProviderSave => 'Guardar';

  @override
  String get aiProviderRemove => 'Quitar proveedor';

  @override
  String aiProviderRemoveConfirm(String name) {
    return '¿Quitar $name? Se elimina su clave guardada.';
  }

  @override
  String get aiProviderNameRequired => 'Ponle un nombre al proveedor.';

  @override
  String get aiAllowWritesTitle => 'Permitir cambios';

  @override
  String get aiAllowWritesDesc =>
      'Permite que el asistente cambie límites y ajustes. Cada cambio sigue necesitando tu aprobación.';

  @override
  String get aiSaveHistoryTitle => 'Guardar chats en este dispositivo';

  @override
  String get aiSaveHistoryDesc =>
      'Conserva las conversaciones para poder abrirlas de nuevo. Desactívalo para no guardar nada.';

  @override
  String get aiMaxStepsTitle => 'Pasos por respuesta';

  @override
  String get aiMaxStepsDesc =>
      'Cuántas llamadas a herramientas puede hacer el asistente para una pregunta.';

  @override
  String get aiInstructionsTitle => 'Tus instrucciones';

  @override
  String get aiInstructionsDesc =>
      'Se añaden a cada chat, por ejemplo cómo te gusta que se redacten las respuestas.';

  @override
  String get aiInstructionsHint =>
      'Por ejemplo: respuestas cortas y en minutos, no en segundos.';

  @override
  String get aiCompactTitle => 'Lista de herramientas compacta';

  @override
  String get aiCompactDesc =>
      'Envía una lista corta de herramientas y deja que el asistente busque el resto. Usa muchos menos tokens.';

  @override
  String get aiClearChats => 'Eliminar todos los chats';

  @override
  String get aiClearChatsConfirm =>
      '¿Eliminar todos los chats guardados? No se puede deshacer.';

  @override
  String get aiClearChatsDone => 'Se eliminaron todos los chats.';

  @override
  String get aiAccessIntro =>
      'Lo que el asistente puede leer. Es independiente de lo que otras apps pueden leer mediante el servidor MCP.';

  @override
  String get aiConsentedTitle =>
      'Proveedores a los que permitiste recibir datos';

  @override
  String get aiConsentedNone => 'Ninguno todavía.';

  @override
  String get aiConsentRevoke => 'Volver a preguntar';

  @override
  String get aiToolsIntro =>
      'Desactiva herramientas concretas o haz que los cambios siempre pregunten. Las herramientas delicadas empiezan desactivadas.';

  @override
  String get aiToolsNone => 'No hay herramientas disponibles aquí.';

  @override
  String get aiWebReadOnly =>
      'En la extensión del navegador, el asistente puede leer el tiempo en sitios web pero no puede cambiar nada.';

  @override
  String get aiCardTitle => 'Asistente de IA';

  @override
  String get aiCardDescription =>
      'Conversa con un modelo sobre tu tiempo de pantalla con tu propia clave de API y deja que otras apps se conecten mediante MCP.';

  @override
  String get aiCardOpen => 'Abrir ajustes de IA';

  @override
  String aiCardStatusProvider(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count proveedores configurados',
      one: '1 proveedor configurado',
    );
    return '$_temp0';
  }

  @override
  String get aiCardStatusNone => 'Aún no hay ningún proveedor configurado';

  @override
  String get aiEffortLabel => 'Razonamiento';

  @override
  String get aiEffortAuto => 'Auto';

  @override
  String get aiEffortOff => 'Desactivado';

  @override
  String get aiEffortLow => 'Bajo';

  @override
  String get aiEffortMedium => 'Medio';

  @override
  String get aiEffortHigh => 'Alto';

  @override
  String get aiEffortHint =>
      'Cuánto piensa el modelo antes de responder. Más alto es más lento y gasta más tokens. No todos los modelos lo admiten.';

  @override
  String get aiProfileTitle => 'Sobre ti';

  @override
  String get aiProfileDesc =>
      'Se comparte con el asistente en cada chat para que te trate por tu nombre y responda a tu manera.';

  @override
  String get aiProfileNameHint => '¿Cómo debería llamarte?';

  @override
  String get aiProfileAboutHint =>
      'Lo que debería saber: tus objetivos, tu horario, qué quieres reducir.';

  @override
  String get aiMemoryTitle => 'Memoria';

  @override
  String get aiMemoryDesc =>
      'Notas cortas que el asistente tiene presentes en cada chat. Se quedan en este dispositivo y van a tu proveedor con cada mensaje.';

  @override
  String get aiMemoryEnableTitle => 'Usar la memoria';

  @override
  String get aiMemoryAdd => 'Añadir una nota';

  @override
  String get aiMemoryHint =>
      'Por ejemplo: estudio de 9 a 12, no sugieras límites en ese horario.';

  @override
  String get aiMemoryEmpty => 'Aún no hay notas.';

  @override
  String get aiMemoryRemove => 'Quitar';

  @override
  String get aiMemoryFull =>
      'La memoria está llena. Quita una nota para añadir otra.';

  @override
  String get aiAutoCompactTitle => 'Resumir chats largos';

  @override
  String get aiAutoCompactDesc =>
      'Cuando un chat se alarga, los mensajes antiguos se sustituyen por un resumen breve para que la conversación siga. El chat completo se mantiene en pantalla.';

  @override
  String get aiCompacting => 'Resumiendo la conversación anterior…';

  @override
  String get aiRemember => 'Recordar esto';

  @override
  String get aiRemembered => 'Guardado en la memoria';

  @override
  String get aiConnectLink => 'Usar Claude, ChatGPT u otra app';

  @override
  String get aiConnectTitle => 'Usa tu propia app de IA con Scolect';

  @override
  String get aiConnectIntro =>
      '¿Ya usas una app de IA como Claude, ChatGPT o Cursor? Puedes dejar que vea tu tiempo de pantalla para preguntarle allí en lugar de aquí. Lleva un minuto.';

  @override
  String get aiConnectStep1Title => 'Permite otras apps en este equipo';

  @override
  String get aiConnectStep1Body =>
      'Esto abre una conexión solo local en este equipo, de modo que únicamente las apps que configures pueden pedir tu uso a Scolect. Scolect no envía nada a internet por su cuenta; la app que conectes puede compartir lo que lee con su propio proveedor de IA. Puedes desactivarlo cuando quieras.';

  @override
  String get aiConnectStep2Title => 'Elige tu app y copia la configuración';

  @override
  String get aiConnectStep2Body =>
      'Elige tu app de la lista. Scolect te muestra exactamente qué copiar y dónde pegarlo.';

  @override
  String get aiConnectStep3Title => 'Pégala y reinicia tu app';

  @override
  String get aiConnectStep3Body =>
      'Luego pregúntale algo como «¿Cuánto tiempo pasé en YouTube esta semana?»';

  @override
  String get aiConnectStep4Title => 'Tú tienes el control';

  @override
  String get aiConnectStep4Body =>
      'Las apps solo leen lo que permites y Scolect te pregunta antes de cambiar algo.';

  @override
  String get aiConnectOn => 'Otras apps pueden conectarse';

  @override
  String get aiConnectOff => 'Otras apps no pueden conectarse';

  @override
  String get aiConnectOpenSetup => 'Elegir mi app y copiar la configuración';

  @override
  String get aiConnectClose => 'Cerrar';

  @override
  String get aiSetupConnectChip => 'Conectar un modelo';

  @override
  String get aiToolHelp => 'Consultó la guía de ayuda';

  @override
  String get aiToolRemember => 'Guardó una nota en la memoria';

  @override
  String get aiToolForget => 'Quitó una nota de la memoria';

  @override
  String get aiCodeCopy => 'Copiar código';

  @override
  String get aiPrivateChat => 'Chat privado (no se guarda)';

  @override
  String get aiPrivateBanner =>
      'Chat privado: esta conversación no se guardará.';

  @override
  String get aiMoreMenu => 'Más';

  @override
  String get aiCopyChat => 'Copiar chat como Markdown';

  @override
  String get aiChatCopied => 'Chat copiado';

  @override
  String get aiWhatIsSent => 'Qué se envía';

  @override
  String get aiSentTitle => 'Lo que recibe el modelo';

  @override
  String get aiSentBody =>
      'Con cada mensaje, el proveedor que elegiste recibe las instrucciones de abajo, la conversación hasta ahora y los resultados de las herramientas que usó. Nada más sale de tu equipo.';

  @override
  String get aiSentNothing =>
      'Envía un mensaje primero para ver lo que se envía.';

  @override
  String aiSentTools(int count) {
    return 'Herramientas ofrecidas ($count)';
  }

  @override
  String get aiSentSystem => 'Instrucciones';

  @override
  String aiTokensUsed(String amount) {
    return '$amount tokens usados en este chat';
  }

  @override
  String get aiAutoDeleteTitle => 'Eliminar chats antiguos';

  @override
  String get aiAutoDeleteDesc =>
      'Los chats guardados más antiguos que esto se eliminan automáticamente. Los fijados se conservan.';

  @override
  String get aiAutoDeleteNever => 'Nunca';

  @override
  String aiAutoDeleteDays(int count) {
    return 'Tras $count días';
  }

  @override
  String get aiWizardStart => 'Configurar con una guía';

  @override
  String aiWizardStep(int step, int total) {
    return 'Paso $step de $total';
  }

  @override
  String get aiWizardPickTitle => '¿Qué modelo quieres usar?';

  @override
  String get aiWizardPickBody =>
      'El asistente necesita un modelo para pensar. Elige uno; puedes cambiarlo cuando quieras.';

  @override
  String get aiWizardLocalName => 'En este equipo';

  @override
  String get aiWizardLocalDesc =>
      'Funciona en tu equipo con Ollama. Privado, sin cuenta ni clave.';

  @override
  String get aiWizardCloudDesc =>
      'Desde la nube de la empresa. Requiere cuenta y clave; puede tener coste.';

  @override
  String get aiWizardOther => 'Otro…';

  @override
  String aiWizardKeyTitle(String name) {
    return 'Añade tu clave de $name';
  }

  @override
  String aiWizardKeyBody(String name) {
    return 'Una clave es como una contraseña que permite a Scolect hablar con $name por ti. Créala en su web y pégala aquí.';
  }

  @override
  String aiWizardGetKey(String name) {
    return 'Abrir la página de claves de $name';
  }

  @override
  String get aiWizardKeyHint => 'Pega tu clave aquí';

  @override
  String get aiWizardKeyStays =>
      'Tu clave se guarda de forma segura en este equipo y solo se envía a esta empresa.';

  @override
  String get aiWizardLocalBody =>
      'Instala e inicia Ollama primero y pulsa Siguiente. Scolect lo buscará en este equipo.';

  @override
  String get aiWizardNext => 'Siguiente';

  @override
  String get aiWizardBack => 'Atrás';

  @override
  String get aiWizardModelsTitle => 'Elige tus modelos';

  @override
  String get aiWizardModelsBody =>
      'Marca uno o más. Podrás cambiar entre ellos en el chat.';

  @override
  String aiWizardPrivacy(String name) {
    return 'Cuando haces una pregunta, los datos necesarios (como nombres de apps y tiempos) se envían a $name. Puedes limitar lo que puede leer en los ajustes del asistente.';
  }

  @override
  String get aiWizardFinish => 'Empezar a chatear';

  @override
  String get aiWizardNoModels =>
      'Conectado, pero no se listaron modelos. Cierra esto y añade uno a mano en los ajustes.';

  @override
  String get aiWizardKeyMissing => 'Pega primero tu clave.';

  @override
  String get aiHistoryPin => 'Fijar';

  @override
  String get aiHistoryUnpin => 'Desfijar';

  @override
  String get aiDisclaimerTitle => 'Usa tu propio modelo de IA';

  @override
  String get aiDisclaimerBody =>
      'Scolect es software de código abierto y no proporciona modelos ni inferencia de IA. Para usar el asistente, conecta tu propio proveedor y clave de API. Todo lo que usas se envía al proveedor que elijas, incluidos tus mensajes, perfil, memoria y resultados de herramientas. No recopilamos tus datos y estos permanecen en tu dispositivo, pero tu proveedor recibe lo necesario para responder.';

  @override
  String get aiDisclaimerDismiss => 'Entendido';

  @override
  String get aiAgentTitle => 'Personalidad del asistente';

  @override
  String get aiAgentDesc =>
      'Dale un nombre al asistente y elige cómo habla y se comporta.';

  @override
  String get aiAgentNameHint => '¿Cómo debería llamarse?';

  @override
  String get aiPersonaLabel => 'Personalidad';

  @override
  String get aiPersonaBalanced => 'Equilibrada';

  @override
  String get aiPersonaFriendly => 'Amable';

  @override
  String get aiPersonaConcise => 'Conciso';

  @override
  String get aiPersonaCoach => 'Entrenador';

  @override
  String get aiPersonaDirect => 'Directo';

  @override
  String get aiPersonaCustomHint =>
      'Describe cómo debe hablar y comportarse. Por ejemplo: paciente, usa palabras sencillas, hace una pregunta a la vez.';

  @override
  String get aiDisplayTitle => 'Visualización del chat';

  @override
  String get aiShowToolsTitle => 'Mostrar llamadas a herramientas';

  @override
  String get aiShowToolsDesc =>
      'Muestra los pasos que ejecutó el asistente, incluidas las herramientas que usó.';

  @override
  String get aiShowThinkingTitle => 'Mostrar progreso';

  @override
  String get aiShowThinkingDesc =>
      'Muestra el estado de pensamiento, reintento y ejecución de herramientas mientras el asistente responde.';

  @override
  String get aiShowTokensTitle => 'Mostrar recuento de tokens';

  @override
  String get aiShowTokensDesc => 'Muestra cuántos tokens ha usado este chat.';

  @override
  String get aiShowStartersTitle => 'Mostrar sugerencias en un chat nuevo';

  @override
  String get aiShowStartersDesc =>
      'Muestra preguntas de ejemplo cuando un chat está vacío.';

  @override
  String get aiShowFollowUpsTitle => 'Mostrar preguntas de seguimiento';

  @override
  String get aiShowFollowUpsDesc =>
      'Muestra preguntas sugeridas para continuar debajo de una respuesta.';

  @override
  String get aiContextTitle => 'Límite de contexto';

  @override
  String get aiContextDesc =>
      'Cuánta conversación puede contener el modelo a la vez. Automático usa el límite conocido del modelo.';

  @override
  String get aiContextAuto => 'Automático';

  @override
  String get countBackgroundAudioTitle =>
      'Contar sitios que reproducen sonido en otras pestañas';

  @override
  String get countBackgroundAudioDescription =>
      'Cuenta también el tiempo de un sitio que reproduce audio o vídeo en una pestaña que no estás mirando, como música o un vídeo que escuchas mientras trabajas. Desactivado por defecto.';

  @override
  String get guardianSectionTitle => 'Control parental';

  @override
  String get guardianStatusOff => 'Desactivado';

  @override
  String get guardianStatusLocked => 'Activado, bloqueado';

  @override
  String get guardianStatusUnlocked => 'Activado, desbloqueado';

  @override
  String get guardianIntro =>
      'Protege los límites, el bloqueo y el seguimiento con un PIN de tutor. Sin el PIN, nadie puede aumentar ni quitar un límite, ocultar el uso, restaurar una copia de seguridad ni permitir que un asistente cambie los ajustes.';

  @override
  String get guardianAdminNote =>
      'Esto solo funciona en una cuenta estándar (sin privilegios de administrador). Quien tenga derechos de administrador aún puede cerrar o eliminar Scolect; los intentos se anotan en el registro de abajo.';

  @override
  String get guardianEnableTitle => 'Activar el control parental';

  @override
  String get guardianEnableDescription =>
      'Elige un PIN y guarda el código de recuperación donde el menor no pueda verlo.';

  @override
  String get guardianEnableAction => 'Configurar';

  @override
  String get guardianDisableTitle => 'Desactivar el control parental';

  @override
  String get guardianDisableDescription =>
      'Elimina el PIN y desbloquea todos los ajustes.';

  @override
  String get guardianDisableAction => 'Desactivar';

  @override
  String get guardianUnlockTitle => 'Desbloquear los ajustes';

  @override
  String get guardianUnlockDescription =>
      'Necesario para cambiar los límites, el bloqueo, el seguimiento y los asistentes.';

  @override
  String get guardianUnlockAction => 'Desbloquear';

  @override
  String get guardianLockNow => 'Bloquear ahora';

  @override
  String get guardianLockedTitle => 'Se requiere el PIN de tutor';

  @override
  String get guardianLockedDescription =>
      'El control parental está activado. Introduce el PIN de tutor para continuar.';

  @override
  String get guardianPinPlaceholder => 'PIN de tutor';

  @override
  String get guardianPinWrong => 'PIN incorrecto.';

  @override
  String guardianPinLockedOut(int minutes) {
    return 'Demasiados intentos. Vuelve a intentarlo en $minutes min.';
  }

  @override
  String get guardianForgotPin => '¿Olvidaste el PIN?';

  @override
  String get guardianNewPinPlaceholder => 'PIN nuevo (al menos 4 caracteres)';

  @override
  String get guardianConfirmPinPlaceholder => 'Repite el PIN';

  @override
  String get guardianPinTooShort => 'Usa al menos 4 caracteres.';

  @override
  String get guardianPinMismatch => 'Los dos PIN no coinciden.';

  @override
  String get guardianChangePinTitle => 'Cambiar PIN';

  @override
  String get guardianChangePinDescription => 'Requiere el PIN actual.';

  @override
  String get guardianCurrentPinPlaceholder => 'PIN actual';

  @override
  String get guardianRecoveryTitle => 'Guarda tu código de recuperación';

  @override
  String get guardianRecoveryDescription =>
      'Este código restablece el PIN si se olvida. Solo se muestra una vez. Si se pierden el PIN y el código, la única solución es restablecer los datos de Scolect.';

  @override
  String get guardianRecoverySaved => 'He guardado el código';

  @override
  String get guardianRecoveryEnterCode => 'Código de recuperación';

  @override
  String get guardianRecoveryAction => 'Restablecer PIN';

  @override
  String get guardianRecoveryWrong => 'Ese código no es correcto.';

  @override
  String get guardianDoneAction => 'Listo';

  @override
  String get guardianBlockingNote =>
      'El bloqueo se ha puesto en estricto para que los límites se apliquen y no solo se notifiquen.';

  @override
  String get guardianDowntimeTitle => 'Tiempo de inactividad';

  @override
  String get guardianDowntimeDescription =>
      'Bloquea todas las aplicaciones excepto las permitidas durante las franjas siguientes, por ejemplo por la noche o en horario escolar.';

  @override
  String get guardianDowntimeAddWindow => 'Añadir franja';

  @override
  String get guardianDowntimeEditWindow => 'Editar franja';

  @override
  String get guardianDowntimeName => 'Nombre';

  @override
  String get guardianDowntimeDays => 'Días';

  @override
  String get guardianDowntimeFrom => 'Desde';

  @override
  String get guardianDowntimeTo => 'Hasta';

  @override
  String get guardianDowntimeNoWindows => 'Aún no hay franjas de inactividad.';

  @override
  String get guardianDowntimeNameDefault => 'Tiempo de inactividad';

  @override
  String get guardianAllowedAppsTitle => 'Aplicaciones siempre permitidas';

  @override
  String get guardianAllowedAppsDescription =>
      'Nombres o identificadores de las aplicaciones que se pueden usar durante el tiempo de inactividad, separados por comas. Finder, Explorer y Scolect siempre están permitidos.';

  @override
  String get guardianSave => 'Guardar';

  @override
  String get guardianDelete => 'Eliminar';

  @override
  String get guardianDayMon => 'Lun';

  @override
  String get guardianDayTue => 'Mar';

  @override
  String get guardianDayWed => 'Mié';

  @override
  String get guardianDayThu => 'Jue';

  @override
  String get guardianDayFri => 'Vie';

  @override
  String get guardianDaySat => 'Sáb';

  @override
  String get guardianDaySun => 'Dom';

  @override
  String get guardianRequestsTitle => 'Solicitudes de más tiempo';

  @override
  String get guardianRequestsEmpty => 'No hay solicitudes pendientes.';

  @override
  String guardianRequestWants(String app) {
    return '$app quiere más tiempo.';
  }

  @override
  String get guardianGrant15 => '15 min';

  @override
  String get guardianGrant60 => '1 hora';

  @override
  String get guardianGrantToday => 'El resto del día';

  @override
  String get guardianDeny => 'Denegar';

  @override
  String get guardianRequestSent => 'Se ha pedido más tiempo a un tutor.';

  @override
  String get guardianLogTitle => 'Registro de actividad';

  @override
  String get guardianLogDescription =>
      'Intentos de cambiar ajustes bloqueados y otros eventos, los más recientes primero.';

  @override
  String get guardianLogEmpty => 'Aún no hay nada.';

  @override
  String get guardianLogClear => 'Borrar registro';

  @override
  String get guardianLogWrongPin => 'Se introdujo un PIN incorrecto';

  @override
  String guardianLogBlocked(String what) {
    return 'Cambio bloqueado: $what';
  }

  @override
  String guardianLogClockBack(String amount) {
    return 'Se atrasó el reloj $amount';
  }

  @override
  String get guardianLogPolicyEdited =>
      'Los ajustes bloqueados se modificaron fuera de la aplicación y se restauraron';

  @override
  String guardianLogGap(String amount) {
    return 'Scolect no estuvo en ejecución durante $amount';
  }

  @override
  String get guardianLogPinChanged => 'PIN cambiado';

  @override
  String get guardianLogEnabled => 'Control parental activado';

  @override
  String get guardianLogDisabled => 'Control parental desactivado';

  @override
  String get guardianLogRecovered =>
      'PIN restablecido con el código de recuperación';

  @override
  String guardianLogOverride(String what) {
    return 'Tiempo extra concedido: $what';
  }

  @override
  String get guardianClockTitle => 'Corrección del reloj';

  @override
  String get guardianClockDescription =>
      'Scolect detectó que se atrasó el reloj del sistema y sigue contando desde donde estaba. Restablécelo después de corregir un reloj que estaba realmente mal.';

  @override
  String get guardianClockReset => 'Restablecer';

  @override
  String get guardianSessionTitle => 'Mantener desbloqueado durante';

  @override
  String get guardianSessionDescription =>
      'Cuánto tiempo permanecen desbloqueados los ajustes después de introducir el PIN.';

  @override
  String get guardianExitTitle => '¿Salir de Scolect?';

  @override
  String get guardianExitDescription =>
      'El control parental está activado. Al salir se detienen los límites y el bloqueo; introduce el PIN de tutor para continuar.';

  @override
  String get guardianAssistantLocked =>
      'El control parental está activado, así que los asistentes pueden leer tu uso pero no cambiar nada.';

  @override
  String get guardianLogQuit =>
      'Se salió de Scolect desde el menú de la bandeja';

  @override
  String guardianUnlockedRetry(int minutes) {
    return 'Desbloqueado durante $minutes min. Repite el cambio.';
  }

  @override
  String get guardianAskMoreTimeTitle => 'Pedir más tiempo';

  @override
  String get guardianAskMoreTimeDescription =>
      'Envía una solicitud para la aplicación que se acaba de bloquear. Un tutor puede conceder tiempo extra con el PIN.';

  @override
  String get guardianAskMoreTimeAction => 'Pedir';

  @override
  String get guardianAskMoreTimeNone =>
      'No se ha bloqueado nada recientemente.';

  @override
  String guardianLogClockRestored(String amount) {
    return 'El reloj se volvió a poner en hora ($amount)';
  }

  @override
  String guardianLogBlockedSync(String what) {
    return 'Una extensión del navegador intentó relajar un límite: $what';
  }

  @override
  String get trayClickTitle => 'Clic';

  @override
  String get trayClickDescription => 'Qué hace el clic izquierdo en el icono.';

  @override
  String get trayClickQuickView => 'Mostrar vista rápida';

  @override
  String get trayClickOpenApp => 'Abrir Scolect';

  @override
  String get traySectionTitle => 'Icono de la bandeja';

  @override
  String get trayPopupTitle => 'Ventana de vista rápida';

  @override
  String get trayPopupDescription =>
      'Un breve resumen de hoy que se abre desde el icono.';

  @override
  String get trayDoubleClickTitle => 'Doble clic';

  @override
  String get trayDoubleClickDescription =>
      'Qué hacen dos clics izquierdos rápidos.';

  @override
  String get trayActionMenu => 'Mostrar menú';

  @override
  String get trayActionNone => 'No hacer nada';

  @override
  String get trayOptions => 'Opciones';

  @override
  String get trayRightClickTitle => 'Clic derecho';

  @override
  String get trayRightClickDescription =>
      'El menú o la vista rápida se mantiene en un clic para que siempre puedas salir.';

  @override
  String get mcpToolGetTraySettings => 'Ajustes del icono de la bandeja';

  @override
  String get mcpToolSetTraySettings =>
      'Cambiar ajustes del icono de la bandeja';

  @override
  String mcpChangeTraySettings(String details) {
    return 'Cambiar los ajustes del icono de la bandeja: $details';
  }

  @override
  String trayUpdateTo(String version) {
    return 'Actualizar a $version';
  }

  @override
  String get mcpUxTitle =>
      'Pregunta a tu app de IA sobre tu tiempo de pantalla';

  @override
  String get mcpUxIntro =>
      'Conecta una app como Claude, Codex o Cursor y pregúntale cosas como «¿Cuánto tiempo pasé en YouTube esta semana?»';

  @override
  String get mcpUxEnableDescription =>
      'Solo pueden conectarse las apps que configures en este ordenador. Scolect no envía nada por internet, pero una app conectada puede compartir lo que lee con su empresa de IA.';

  @override
  String get mcpUxOn =>
      'Activado. Mantén Scolect abierto mientras usas tu app de IA.';

  @override
  String get mcpUxOff => 'Desactivado. Ninguna app puede leer nada.';

  @override
  String get mcpUxStartFailed =>
      'Scolect no pudo iniciar la conexión. Puede que otro programa lo impida.';

  @override
  String get mcpUxFix => 'Arreglar';

  @override
  String get mcpUxConnectTitle => '1. Conecta tu app de IA';

  @override
  String get mcpUxConnectHint =>
      'Elige la app que usas. Scolect te guía paso a paso.';

  @override
  String get mcpUxOtherApp => 'Otra app';

  @override
  String get mcpUxAppNameHint => 'Nombre de la app, por ejemplo Cursor';

  @override
  String get mcpUxNotUsedYet => 'Aún sin conectar';

  @override
  String get mcpUxSetup => 'Pasos de configuración';

  @override
  String get mcpUxRemove => 'Quitar';

  @override
  String get mcpUxSeeTitle => '2. Elige qué puede ver';

  @override
  String get mcpUxAppsHint => 'Qué apps usas y durante cuánto tiempo.';

  @override
  String get mcpUxWebsitesHint =>
      'Qué sitios web visitas y durante cuánto tiempo.';

  @override
  String get mcpUxFocusHint => 'Tus sesiones de concentración.';

  @override
  String get mcpUxLimitsHint => 'Los límites diarios que has puesto.';

  @override
  String get mcpUxMorePrivate =>
      'Datos más personales. Permanecen desactivados salvo que los actives.';

  @override
  String get mcpUxChangeTitle => '3. ¿Puede cambiar cosas?';

  @override
  String get mcpUxViewOnly => 'No, solo puede mirar';

  @override
  String get mcpUxViewOnlyHint =>
      'Puede responder preguntas, pero no cambiar nada.';

  @override
  String get mcpUxAskFirst => 'Sí, pero pregúntame antes';

  @override
  String get mcpUxAskFirstHint =>
      'Puede poner límites, ordenar categorías o usar el temporizador. Tú apruebas los cambios en Scolect y puedes deshacer la mayoría.';

  @override
  String get mcpUxAdvanced => 'Ajustes avanzados';

  @override
  String get mcpUxAdvancedHint => 'No los necesitas para el uso normal.';

  @override
  String get mcpUxManual => 'Configuración manual';

  @override
  String mcpUxDialogTitle(String app) {
    return 'Conectar $app';
  }

  @override
  String get mcpUxDesktop1 => 'Guarda el complemento de Scolect.';

  @override
  String get mcpUxSaveAddon => 'Guardar complemento';

  @override
  String get mcpUxDesktop2 =>
      'Abre el archivo guardado. Claude Desktop pedirá instalarlo.';

  @override
  String get mcpUxDesktop3 =>
      'Cuando pida un token de Scolect, pega tu código de acceso.';

  @override
  String mcpUxDesktopPort(String port) {
    return 'En el puerto, escribe $port.';
  }

  @override
  String get mcpUxCopyCode => 'Copiar código de acceso';

  @override
  String get mcpUxTerm1 => 'Copia el comando de configuración.';

  @override
  String get mcpUxCopyCommand => 'Copiar comando';

  @override
  String get mcpUxTerm2 => 'Abre una terminal, pégalo y pulsa Intro.';

  @override
  String get mcpUxCopyStep => 'Copia los ajustes.';

  @override
  String get mcpUxCopySettings => 'Copiar ajustes';

  @override
  String get mcpUxCodex2 =>
      'Añade la primera parte al archivo .codex/config.toml de tu carpeta personal. Ejecuta la última línea en una terminal.';

  @override
  String get mcpUxOther2 =>
      'En tu app, busca los ajustes de servidores MCP, añade uno y pega.';

  @override
  String mcpUxRestart(String app) {
    return 'Cierra $app y vuelve a abrirla.';
  }

  @override
  String get mcpUxTry =>
      'Después pregúntale: «¿Cuánto tiempo de pantalla tuve hoy?»';

  @override
  String get mcpUxPrivate =>
      'El código de acceso funciona como una contraseña. No lo compartas.';

  @override
  String get mcpUxShowDetails => 'Ver lo que se copia';

  @override
  String get mcpUxWaiting => 'Esperando a que tu app se conecte…';

  @override
  String get mcpUxSuccess =>
      '¡Conectado! Scolect ha recibido la señal de tu app.';

  @override
  String get mcpUxNewCode => 'Crear un código nuevo';

  @override
  String get exportIncludePrivateTitle => 'Incluir apps y sitios web privados';

  @override
  String get exportIncludePrivateOffDescription =>
      'Los elementos privados se excluyen de la lista y de los totales.';

  @override
  String get exportIncludePrivateWarning =>
      'El archivo no está protegido con contraseña. Cualquiera que lo abra podrá ver tus elementos privados.';

  @override
  String get exportIncludePrivateSetupHint =>
      'Define una contraseña del modo privado en Ajustes para incluir elementos privados.';

  @override
  String get exportPrivateOnlyNote =>
      'Estás viendo elementos privados, así que este archivo solo los contendrá a ellos.';
}
