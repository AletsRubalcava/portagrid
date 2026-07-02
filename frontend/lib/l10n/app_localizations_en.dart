// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'PortaGrid';

  @override
  String welcomeUser(Object name) {
    return 'Hola, $name';
  }

  @override
  String get welcomeSubtitle => 'Tu workspace está listo';

  @override
  String get scrollableProjectSection => 'Mis Proyectos';

  @override
  String get scrollableButtonSection => 'Ver todo';

  @override
  String get scrollableGallerySection => 'Mis Galerías';

  @override
  String get mediaButtonTitle => 'Archivo Global';

  @override
  String get mediaButtonSubtitle => 'Todos tus archivos';

  @override
  String get personalGalleryTitle => 'Galería de Perfil';

  @override
  String get personalGallerySubtitle => 'Tu galería personal';

  @override
  String get commentSectionTitle => 'Comentatios Recientes';
}
