/// Constantes globales de la aplicacion ServiTec.
class AppConstants {
  AppConstants._();

  // === APP ===
  static const String appName = 'ServiTec';
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';
  static const String appPackageId = 'com.codevnexus.servitec';

  // === BASE DE DATOS LOCAL ===
  static const String localDbName = 'servitec.db';
  static const int localDbVersion = 1;

  // === TURSO ===
  static const String tursoHealthEndpoint = '/health';
  static const String tursoPipelineEndpoint = '/v2/pipeline';
  static const Duration tursoTimeout = Duration(seconds: 30);
  static const Duration tursoHealthTimeout = Duration(seconds: 10);

  // === SECURE STORAGE KEYS ===
  static const String keyTursoUrl = 'turso_url';
  static const String keyTursoToken = 'turso_token';
  static const String keySessionUserId = 'session_user_id';
  static const String keySessionCedula = 'session_cedula';
  static const String keySessionNombre = 'session_nombre';
  static const String keySessionRol = 'session_rol';
  static const String keyIsAuthenticated = 'is_authenticated';
  static const String keyIsConfigured = 'is_configured';
  static const String keyLastSync = 'last_sync_timestamp';

  // === TIPOS DE DOCUMENTO ===
  static const String docRuc = 'RUC';
  static const String docCedula = 'CEDULA';
  static const String docPasaporte = 'PASAPORTE';
  static const String docSinDocumento = 'SIN_DOCUMENTO';
  static const String sinDocumentoPlaceholder = '9999999999';

  // === TIPOS DE INFORME ===
  static const String informeResidencial = 'RESIDENCIAL';
  static const String informeComercial = 'COMERCIAL';
  static const String informeIndustrial = 'INDUSTRIAL';

  // === ESTADOS DE INFORME ===
  static const String estadoBorrador = 'BORRADOR';
  static const String estadoFinalizado = 'FINALIZADO';
  static const String estadoSincronizado = 'SINCRONIZADO';

  // === ROLES ===
  static const String rolTecnico = 'TECNICO';
  static const String rolAdministrador = 'ADMINISTRADOR';
  static const String rolSupervisor = 'SUPERVISOR';

  // === SINCRONIZACION ===
  static const Duration syncInterval = Duration(minutes: 15);
  static const int syncBatchSize = 50;

  // === PDF ===
  static const String pdfExportDir = 'informes_pdf';
  static const double pdfPageWidth = 595.28; // A4 en puntos
  static const double pdfPageHeight = 841.89;
  static const double pdfMargin = 28.35; // 1cm

  // === IMAGENES ===
  static const int maxImageWidth = 1280;
  static const int maxImageHeight = 960;
  static const int imageQuality = 75;
  static const int maxImagesPerInforme = 10;
  static const int maxImageSizeBytes = 5242880; // 5MB

  // === PAGINACION ===
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // === TABLET / RESPONSIVE ===
  static const double tabletBreakpoint = 600.0;
  static const double desktopBreakpoint = 1200.0;
  static const double maxContentWidth = 1400.0;
  static const double splitPanelRatio = 0.45;
  static const double minSidePanelWidth = 320.0;
  static const double maxSidePanelWidth = 480.0;

  // === FORMULARIOS ===
  static const int maxQuestionsPerForm = 50;
  static const int maxActivitiesPerInforme = 30;

  // === VALIDACIONES ===
  static const int rucLength = 13;
  static const int cedulaLength = 10;
  static const int pasaporteMinLength = 8;
  static const int pasaporteMaxLength = 12;
  static const int passwordMinLength = 6;
  static const int nombreMinLength = 3;
  static const int direccionMaxLength = 200;
  static const int observacionMaxLength = 500;

  // === HASH ===
  static const String hashAlgorithm = 'sha256';
  static const int hashIterations = 1;

  // === FECHAS ===
  static const String dateFormat = 'dd/MM/yyyy';
  static const String dateTimeFormat = 'dd/MM/yyyy HH:mm';
  static const String timeFormat = 'HH:mm';
  static const String isoFormat = 'yyyy-MM-ddTHH:mm:ss';
  static const String pdfDateFormat = 'dd/MM/yyyy HH:mm:ss';

  // === STORAGE PATHS ===
  static const String imagesDir = 'inspection_images';
  static const String pdfDir = 'informes_pdf';
  static const String backupDir = 'backups';
  static const String signaturesDir = 'signatures';

  // === SYNC FLAGS ===
  static const String syncDirUp = 'UP';
  static const String syncDirDown = 'DOWN';
  static const String syncDirBoth = 'BOTH';

  // === EMAIL ===
  static const String keyEmailApiKey = 'email_api_key';
  static const String keyEmailFrom = 'email_from_address';

  // === ERRORES UI ===
  static const Duration errorDisplayDuration = Duration(seconds: 4);
  static const Duration successDisplayDuration = Duration(seconds: 3);
  static const Duration splashDuration = Duration(seconds: 2);
  static const Duration debounceSearch = Duration(milliseconds: 400);
}
