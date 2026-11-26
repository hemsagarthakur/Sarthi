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

  @override
  String get headerWordmark => 'Sarthi';

  @override
  String get languageSwitchLabel => 'EN / नेपाली';

  @override
  String get languageSwitchSemantics => 'Change language';

  @override
  String get listenAction => 'Listen';

  @override
  String get helpAction => 'HELP';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get artworkPlace => 'Map pin';

  @override
  String get artworkBus => 'Blue microbus';

  @override
  String get artworkDone => 'Gold star';

  @override
  String get artworkHelp => 'Warning sign';

  @override
  String get artworkHome => 'Home';

  @override
  String get artworkCentre => 'Centre';

  @override
  String get artworkMarket => 'Market';

  @override
  String get artworkWalk => 'Walking person';

  @override
  String get artworkTraveller => 'Traveller';

  @override
  String get artworkCaretaker => 'Caretaker';

  @override
  String get artworkPhone => 'Phone';

  @override
  String get galleryOpenAction => 'Component gallery';

  @override
  String get galleryTitle => 'Component gallery';

  @override
  String get galleryButtons => 'Buttons';

  @override
  String get galleryFields => 'Fields';

  @override
  String get galleryIllustrations => 'Pictures';

  @override
  String get gallerySteps => 'Step labels';

  @override
  String get galleryPeople => 'Linked people';

  @override
  String get galleryPrimarySample => 'Start trip';

  @override
  String get galleryRouteSample => 'Easy route';

  @override
  String get galleryRouteDetail => 'Sample route detail';

  @override
  String get galleryFieldLabel => 'Email or mobile';

  @override
  String get galleryPasswordLabel => 'Password';

  @override
  String get galleryErrorSample => 'Please check this and try again.';

  @override
  String get gallerySampleName => 'Sample person';

  @override
  String get gallerySampleStatus => 'Linked (sample data)';

  @override
  String get galleryNoAction => 'No action yet';

  @override
  String get galleryTemporaryNote =>
      'Grey icons are temporary until the original artwork is approved.';

  @override
  String stepIndicator(String current, String total) {
    return 'STEP $current OF $total';
  }

  @override
  String stepIndicatorSemantics(String current, String total) {
    return 'Step $current of $total';
  }

  @override
  String galleryLastAction(String action) {
    return 'Last action: $action';
  }

  @override
  String get roleTravellerCard => 'Traveller';

  @override
  String get roleCaretakerCard => 'Caretaker';

  @override
  String get newPlaceCard => 'New place';

  @override
  String get galleryRoles => 'Role cards';

  @override
  String get galleryDestinations => 'Destination cards';

  @override
  String get gallerySampleHome => 'Home';

  @override
  String get gallerySampleCentre => 'Work / Centre';

  @override
  String get gallerySampleMarket => 'Market';

  @override
  String get welcomeStartAction => 'Start';

  @override
  String get roleChoiceTitle => 'Who are you?';

  @override
  String get iAmTravellingAction => 'I am travelling';

  @override
  String get iAmCaretakerAction => 'I am a caretaker';

  @override
  String get travellerSignInTitle => 'Traveller sign in';

  @override
  String get caretakerSignInTitle => 'Caretaker sign in';

  @override
  String get signInIntro => 'Enter your details to continue.';

  @override
  String get identifierLabel => 'Email or mobile number';

  @override
  String get identifierHint => 'Enter email or mobile';

  @override
  String get passwordLabel => 'Password';

  @override
  String get loginAction => 'Login to Sarthi';

  @override
  String get backToRoleAction => 'Back to role selection';

  @override
  String get identifierMissing => 'Please enter your email or mobile number.';

  @override
  String get identifierInvalid => 'Please check your email or mobile number.';

  @override
  String get passwordMissing => 'Please enter your password.';

  @override
  String get signInRejected => 'Those details did not match. Please try again.';

  @override
  String get signInUnavailable =>
      'Sign in is not working right now. Please try again later.';

  @override
  String get openWelcomeAction => 'Welcome screen';
}
