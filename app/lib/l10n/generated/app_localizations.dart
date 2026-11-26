import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ne.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('ne'),
  ];

  /// The fixed Sarthi brand wordmark.
  ///
  /// In en, this message translates to:
  /// **'SARTHI'**
  String get sarthiBrand;

  /// Tagline on the temporary foundation view.
  ///
  /// In en, this message translates to:
  /// **'Your Travel Guide'**
  String get travelGuideTagline;

  /// Temporary foundation verification label.
  ///
  /// In en, this message translates to:
  /// **'Application foundation'**
  String get applicationFoundation;

  /// Screen-reader description of the original Sarthi logo.
  ///
  /// In en, this message translates to:
  /// **'Sarthi logo: route line with two pins'**
  String get logoSemantics;

  /// Opens the temporary navigation check by path.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextAction;

  /// Opens the temporary navigation check by route name.
  ///
  /// In en, this message translates to:
  /// **'By name'**
  String get namedRouteAction;

  /// Accessibility label for the named-route action icon.
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get routeIconLabel;

  /// Title and icon label on the temporary navigation view.
  ///
  /// In en, this message translates to:
  /// **'Navigation check'**
  String get navigationCheckTitle;

  /// Temporary navigation verification message.
  ///
  /// In en, this message translates to:
  /// **'Routes are connected.'**
  String get routesConnected;

  /// Title and icon label for an unknown route.
  ///
  /// In en, this message translates to:
  /// **'Page unavailable'**
  String get pageUnavailable;

  /// Unknown-route recovery instruction.
  ///
  /// In en, this message translates to:
  /// **'Return to the Sarthi foundation.'**
  String get returnToFoundation;

  /// Returns from an unknown route to the foundation view.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeAction;

  /// Returns from the navigation check to the previous view.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get backAction;

  /// Heading for the temporary language verification control.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageLabel;

  /// English language option, shown by its own name.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get englishOption;

  /// Nepali language option, shown by its own name.
  ///
  /// In en, this message translates to:
  /// **'नेपाली'**
  String get nepaliOption;

  /// Indicates the currently selected language.
  ///
  /// In en, this message translates to:
  /// **'Selected language: {language}'**
  String selectedLanguage(String language);

  /// Shown when saving a language choice fails.
  ///
  /// In en, this message translates to:
  /// **'Language could not be saved. Choose it again to retry.'**
  String get languageSaveFailed;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ne'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ne':
      return AppLocalizationsNe();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
