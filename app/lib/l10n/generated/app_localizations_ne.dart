// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Nepali (`ne`).
class AppLocalizationsNe extends AppLocalizations {
  AppLocalizationsNe([String locale = 'ne']) : super(locale);

  @override
  String get sarthiBrand => 'SARTHI';

  @override
  String get travelGuideTagline => 'तपाईंको यात्रा साथी';

  @override
  String get applicationFoundation => 'सार्थी एपको आधार';

  @override
  String get logoSemantics => 'सार्थीको लोगो: दुई स्थान चिन्ह जोड्ने बाटो';

  @override
  String get nextAction => 'अर्को';

  @override
  String get namedRouteAction => 'नामबाट';

  @override
  String get routeIconLabel => 'मार्ग';

  @override
  String get navigationCheckTitle => 'पृष्ठ जाँच';

  @override
  String get routesConnected => 'पृष्ठहरू जोडिएका छन्।';

  @override
  String get pageUnavailable => 'यो पृष्ठ उपलब्ध छैन';

  @override
  String get returnToFoundation => 'सार्थीको सुरु पृष्ठमा फर्कनुहोस्।';

  @override
  String get homeAction => 'सुरु';

  @override
  String get backAction => 'पछाडि';

  @override
  String get languageLabel => 'भाषा';

  @override
  String get englishOption => 'English';

  @override
  String get nepaliOption => 'नेपाली';

  @override
  String selectedLanguage(String language) {
    return 'छानिएको भाषा: $language';
  }

  @override
  String get languageSaveFailed =>
      'भाषा सेभ हुन सकेन। फेरि छानेर प्रयास गर्नुहोस्।';

  @override
  String get headerWordmark => 'Sarthi';

  @override
  String get languageSwitchLabel => 'EN / नेपाली';

  @override
  String get languageSwitchSemantics => 'भाषा बदल्नुहोस्';

  @override
  String get listenAction => 'सुन्नुहोस्';

  @override
  String get helpAction => 'सहयोग';

  @override
  String get showPassword => 'पासवर्ड देखाउनुहोस्';

  @override
  String get hidePassword => 'पासवर्ड लुकाउनुहोस्';

  @override
  String get artworkPlace => 'नक्सा चिन्ह';

  @override
  String get artworkBus => 'निलो माइक्रोबस';

  @override
  String get artworkDone => 'सुनौलो तारा';

  @override
  String get artworkHelp => 'चेतावनी चिन्ह';

  @override
  String get artworkHome => 'घर';

  @override
  String get artworkCentre => 'केन्द्र';

  @override
  String get artworkMarket => 'बजार';

  @override
  String get artworkWalk => 'हिँडिरहेको व्यक्ति';

  @override
  String get artworkTraveller => 'यात्री';

  @override
  String get artworkCaretaker => 'हेरचाहकर्ता';

  @override
  String get artworkPhone => 'फोन';

  @override
  String get galleryOpenAction => 'कम्पोनेन्ट ग्यालरी';

  @override
  String get galleryTitle => 'कम्पोनेन्ट ग्यालरी';

  @override
  String get galleryButtons => 'बटनहरू';

  @override
  String get galleryFields => 'फिल्डहरू';

  @override
  String get galleryIllustrations => 'चित्रहरू';

  @override
  String get gallerySteps => 'चरण लेबलहरू';

  @override
  String get galleryPeople => 'जोडिएका व्यक्तिहरू';

  @override
  String get galleryPrimarySample => 'यात्रा सुरु गर्नुहोस्';

  @override
  String get galleryRouteSample => 'सजिलो बाटो';

  @override
  String get galleryRouteDetail => 'नमूना बाटो विवरण';

  @override
  String get galleryFieldLabel => 'इमेल वा मोबाइल';

  @override
  String get galleryPasswordLabel => 'पासवर्ड';

  @override
  String get galleryErrorSample => 'कृपया जाँचेर फेरि प्रयास गर्नुहोस्।';

  @override
  String get gallerySampleName => 'नमूना व्यक्ति';

  @override
  String get gallerySampleStatus => 'जोडिएको (नमूना डाटा)';

  @override
  String get galleryNoAction => 'अहिलेसम्म कुनै कार्य छैन';

  @override
  String get galleryTemporaryNote =>
      'मूल चित्र स्वीकृत नभएसम्म खैरो चिन्हहरू अस्थायी हुन्।';

  @override
  String stepIndicator(String current, String total) {
    return 'चरण $current / $total';
  }

  @override
  String stepIndicatorSemantics(String current, String total) {
    return 'चरण $current, जम्मा $total';
  }

  @override
  String galleryLastAction(String action) {
    return 'पछिल्लो कार्य: $action';
  }

  @override
  String get roleTravellerCard => 'यात्री';

  @override
  String get roleCaretakerCard => 'हेरचाहकर्ता';

  @override
  String get newPlaceCard => 'नयाँ ठाउँ';

  @override
  String get galleryRoles => 'भूमिका कार्डहरू';

  @override
  String get galleryDestinations => 'गन्तव्य कार्डहरू';

  @override
  String get gallerySampleHome => 'घर';

  @override
  String get gallerySampleCentre => 'काम / केन्द्र';

  @override
  String get gallerySampleMarket => 'बजार';

  @override
  String get welcomeStartAction => 'सुरु गर्नुहोस्';

  @override
  String get roleChoiceTitle => 'तपाईं को हुनुहुन्छ?';

  @override
  String get iAmTravellingAction => 'म यात्रा गर्दैछु';

  @override
  String get iAmCaretakerAction => 'म हेरचाहकर्ता हुँ';

  @override
  String get travellerSignInTitle => 'यात्री साइन इन';

  @override
  String get caretakerSignInTitle => 'हेरचाहकर्ता साइन इन';

  @override
  String get signInIntro => 'जारी राख्न आफ्नो विवरण लेख्नुहोस्।';

  @override
  String get identifierLabel => 'इमेल वा मोबाइल नम्बर';

  @override
  String get identifierHint => 'इमेल वा मोबाइल लेख्नुहोस्';

  @override
  String get passwordLabel => 'पासवर्ड';

  @override
  String get loginAction => 'सार्थीमा लगइन गर्नुहोस्';

  @override
  String get backToRoleAction => 'भूमिका छनोटमा फर्कनुहोस्';

  @override
  String get identifierMissing =>
      'कृपया आफ्नो इमेल वा मोबाइल नम्बर लेख्नुहोस्।';

  @override
  String get identifierInvalid =>
      'कृपया आफ्नो इमेल वा मोबाइल नम्बर जाँच्नुहोस्।';

  @override
  String get passwordMissing => 'कृपया आफ्नो पासवर्ड लेख्नुहोस्।';

  @override
  String get signInRejected => 'यी विवरण मिलेनन्। कृपया फेरि प्रयास गर्नुहोस्।';

  @override
  String get signInUnavailable =>
      'अहिले साइन इन भइरहेको छैन। कृपया पछि फेरि प्रयास गर्नुहोस्।';

  @override
  String get openWelcomeAction => 'स्वागत पृष्ठ';
}
