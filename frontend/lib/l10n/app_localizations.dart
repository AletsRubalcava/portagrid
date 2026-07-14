import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'PortaGrid'**
  String get appTitle;

  /// No description provided for @welcomeUser.
  ///
  /// In en, this message translates to:
  /// **'Hola, {name}'**
  String welcomeUser(Object name);

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tu workspace está listo'**
  String get welcomeSubtitle;

  /// No description provided for @scrollableProjectSection.
  ///
  /// In en, this message translates to:
  /// **'Mis Proyectos'**
  String get scrollableProjectSection;

  /// No description provided for @scrollableButtonSection.
  ///
  /// In en, this message translates to:
  /// **'Ver todo'**
  String get scrollableButtonSection;

  /// No description provided for @scrollableGallerySection.
  ///
  /// In en, this message translates to:
  /// **'Mis Galerías'**
  String get scrollableGallerySection;

  /// No description provided for @mediaButtonTitle.
  ///
  /// In en, this message translates to:
  /// **'Archivo Global'**
  String get mediaButtonTitle;

  /// No description provided for @mediaButtonSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Todos tus archivos'**
  String get mediaButtonSubtitle;

  /// No description provided for @personalGalleryTitle.
  ///
  /// In en, this message translates to:
  /// **'Galería de Perfil'**
  String get personalGalleryTitle;

  /// No description provided for @personalGallerySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tu galería personal'**
  String get personalGallerySubtitle;

  /// No description provided for @commentSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Comentatios Recientes'**
  String get commentSectionTitle;

  /// No description provided for @projectSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Mis Proyectos'**
  String get projectSectionTitle;

  /// No description provided for @projectSectionGalleryNumber.
  ///
  /// In en, this message translates to:
  /// **'{number} proyectos activos'**
  String projectSectionGalleryNumber(Object number);

  /// No description provided for @gallerySectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Mis Galerías'**
  String get gallerySectionTitle;

  /// No description provided for @gallerySectionGalleryNumber.
  ///
  /// In en, this message translates to:
  /// **'{number} galerías activas'**
  String gallerySectionGalleryNumber(Object number);

  /// No description provided for @newProject.
  ///
  /// In en, this message translates to:
  /// **'Nuevo proyecto'**
  String get newProject;

  /// No description provided for @newGallery.
  ///
  /// In en, this message translates to:
  /// **'Nueva galería'**
  String get newGallery;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
