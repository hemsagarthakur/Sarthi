// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get sarthiBrand => 'SARTHI';

  @override
  String get travelGuideTagline => 'Your Travel Guide';

  @override
  String get applicationFoundation => 'Application foundation';

  @override
  String get logoSemantics => 'Sarthi logo: route line with two pins';

  @override
  String get nextAction => 'Next';

  @override
  String get namedRouteAction => 'By name';

  @override
  String get routeIconLabel => 'Route';

  @override
  String get navigationCheckTitle => 'Navigation check';

  @override
  String get routesConnected => 'Routes are connected.';

  @override
  String get pageUnavailable => 'Page unavailable';

  @override
  String get returnToFoundation => 'Return to the Sarthi foundation.';

  @override
  String get homeAction => 'Home';

  @override
  String get backAction => 'Back';

  @override
  String get languageLabel => 'Language';

  @override
  String get englishOption => 'English';

  @override
  String get nepaliOption => 'नेपाली';

  @override
  String selectedLanguage(String language) {
    return 'Selected language: $language';
  }

  @override
  String get languageSaveFailed =>
      'Language could not be saved. Choose it again to retry.';
}
