import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart' deferred as app_localizations_en;
import 'app_localizations_ru.dart' deferred as app_localizations_ru;
import 'app_localizations_uz.dart' deferred as app_localizations_uz;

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
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ru'),
    Locale('uz'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Minds App'**
  String get appTitle;

  /// No description provided for @allMinds.
  ///
  /// In en, this message translates to:
  /// **'All Minds'**
  String get allMinds;

  /// No description provided for @writeToDb.
  ///
  /// In en, this message translates to:
  /// **'Write To Mind'**
  String get writeToDb;

  /// No description provided for @addThought.
  ///
  /// In en, this message translates to:
  /// **'Add Mind'**
  String get addThought;

  /// No description provided for @editMind.
  ///
  /// In en, this message translates to:
  /// **'Edit Mind'**
  String get editMind;

  /// No description provided for @mind.
  ///
  /// In en, this message translates to:
  /// **'Mind'**
  String get mind;

  /// No description provided for @subjectLabel.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get subjectLabel;

  /// No description provided for @addM.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addM;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @pleaseFill.
  ///
  /// In en, this message translates to:
  /// **'Please fill all fields.'**
  String get pleaseFill;

  /// No description provided for @mindAdded.
  ///
  /// In en, this message translates to:
  /// **'New mind added!'**
  String get mindAdded;

  /// No description provided for @noMind.
  ///
  /// In en, this message translates to:
  /// **'No mind added yet!'**
  String get noMind;

  /// No description provided for @emailSubject.
  ///
  /// In en, this message translates to:
  /// **'Feedback / Suggestion'**
  String get emailSubject;

  /// No description provided for @emailBody.
  ///
  /// In en, this message translates to:
  /// **'Hello,\n\nI need help with the following topic:'**
  String get emailBody;

  /// No description provided for @emailError.
  ///
  /// In en, this message translates to:
  /// **'Could not open the email app'**
  String get emailError;

  /// No description provided for @appTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get appTheme;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get changeLanguage;

  /// No description provided for @appRate.
  ///
  /// In en, this message translates to:
  /// **'Rate the App'**
  String get appRate;

  /// No description provided for @appAbout.
  ///
  /// In en, this message translates to:
  /// **'About the App'**
  String get appAbout;

  /// No description provided for @appAbout1.
  ///
  /// In en, this message translates to:
  /// **'This app is designed to save users\' thoughts.'**
  String get appAbout1;

  /// No description provided for @editUsername.
  ///
  /// In en, this message translates to:
  /// **'Edit Your Name'**
  String get editUsername;

  /// No description provided for @enterNewName.
  ///
  /// In en, this message translates to:
  /// **'Enter Your Name'**
  String get enterNewName;

  /// No description provided for @saveNewUsername.
  ///
  /// In en, this message translates to:
  /// **'Save Name'**
  String get saveNewUsername;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return lookupAppLocalizations(locale);
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ru', 'uz'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

Future<AppLocalizations> lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return app_localizations_en.loadLibrary().then(
        (dynamic _) => app_localizations_en.AppLocalizationsEn(),
      );
    case 'ru':
      return app_localizations_ru.loadLibrary().then(
        (dynamic _) => app_localizations_ru.AppLocalizationsRu(),
      );
    case 'uz':
      return app_localizations_uz.loadLibrary().then(
        (dynamic _) => app_localizations_uz.AppLocalizationsUz(),
      );
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
