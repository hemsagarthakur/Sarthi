import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'config/app_config.dart';
import 'l10n/generated/app_localizations.dart';
import 'mock/mock_alert_service.dart';
import 'mock/mock_auth_service.dart';
import 'mock/mock_caretaker_link_service.dart';
import 'mock/mock_journey_monitor_service.dart';
import 'mock/mock_linked_traveller_service.dart';
import 'mock/mock_place_request_service.dart';
import 'mock/mock_places_service.dart';
import 'mock/mock_trip_history_service.dart';
import 'providers/app_state.dart';
import 'providers/session_state.dart';
import 'routes/app_route_names.dart';
import 'routes/app_router.dart';
import 'services/alert_service.dart';
import 'services/api_client.dart';
import 'services/auth_service.dart';
import 'services/caretaker_link_service.dart';
import 'services/journey_monitor_service.dart';
import 'services/linked_traveller_service.dart';
import 'services/place_request_service.dart';
import 'services/places_service.dart';
import 'services/trip_history_service.dart';
import 'services/secure_token_store.dart';
import 'theme/app_theme.dart';

class SarthiApp extends StatefulWidget {
  /// When supplied, [appState] is owned and disposed by the root widget.
  const SarthiApp({
    super.key,
    this.appState,
    this.authService,
    this.placesService,
    this.placeRequestService,
    this.tripHistoryService,
    this.caretakerLinkService,
    this.linkedTravellerService,
    this.journeyMonitorService,
    this.alertService,
    this.initialLocation = AppRoutePaths.root,
  });

  final AppState? appState;

  /// Defaults to the temporary [MockAuthService] until the backend
  /// authentication API exists (Phase 4).
  final AuthService? authService;

  /// Defaults to the temporary [MockPlacesService] (sample places per
  /// traveller for this session) until the backend places API exists.
  final PlacesService? placesService;

  /// Default mocks: no caretaker linked (linking is 3F) and no trips (no
  /// journeys until 3G).
  final PlaceRequestService? placeRequestService;
  final TripHistoryService? tripHistoryService;

  /// Default mock: no linked caretakers until linking exists (3F).
  final CaretakerLinkService? caretakerLinkService;

  /// Default mock: no linked travellers until linking exists (3F).
  final LinkedTravellerService? linkedTravellerService;

  /// Default mocks: no journeys (3G) and no alerts (3G/3H) are invented.
  final JourneyMonitorService? journeyMonitorService;
  final AlertService? alertService;

  /// First route; tests use it to open a screen directly.
  final String initialLocation;

  @override
  State<SarthiApp> createState() => _SarthiAppState();
}

class _SarthiAppState extends State<SarthiApp> {
  late final AppState _appState = widget.appState ?? AppState();
  late final AppConfig _config = AppConfig.fromEnvironment();
  late final ApiClient _apiClient = ApiClient(_config);
  late final SecureTokenStore _tokenStore = SecureTokenStore();
  late final AuthService _authService = widget.authService ?? MockAuthService();
  late final PlacesService _placesService =
      widget.placesService ?? MockPlacesService(links: _linkedTravellerService);
  late final PlaceRequestService _placeRequestService =
      widget.placeRequestService ??
      MockPlaceRequestService(links: _linkedTravellerService);
  late final TripHistoryService _tripHistoryService =
      widget.tripHistoryService ??
      MockTripHistoryService(links: _linkedTravellerService);
  late final CaretakerLinkService _caretakerLinkService =
      widget.caretakerLinkService ?? MockCaretakerLinkService();
  late final LinkedTravellerService _linkedTravellerService =
      widget.linkedTravellerService ?? MockLinkedTravellerService();
  late final JourneyMonitorService _journeyMonitorService =
      widget.journeyMonitorService ??
      MockJourneyMonitorService(links: _linkedTravellerService);
  late final AlertService _alertService =
      widget.alertService ?? MockAlertService(links: _linkedTravellerService);
  late final SessionState _session = SessionState();
  late final GoRouter _router = AppRouter.createRouter(
    session: _session,
    initialLocation: widget.initialLocation,
  );

  @override
  void dispose() {
    _router.dispose();
    _session.dispose();
    _apiClient.dispose();
    _appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AppState>.value(value: _appState),
        Provider<AppConfig>.value(value: _config),
        Provider<ApiClient>.value(value: _apiClient),
        Provider<SecureTokenStore>.value(value: _tokenStore),
        Provider<AuthService>.value(value: _authService),
        Provider<PlacesService>.value(value: _placesService),
        Provider<PlaceRequestService>.value(value: _placeRequestService),
        Provider<TripHistoryService>.value(value: _tripHistoryService),
        Provider<CaretakerLinkService>.value(value: _caretakerLinkService),
        Provider<LinkedTravellerService>.value(value: _linkedTravellerService),
        Provider<JourneyMonitorService>.value(value: _journeyMonitorService),
        Provider<AlertService>.value(value: _alertService),
        ChangeNotifierProvider<SessionState>.value(value: _session),
      ],
      child: Consumer<AppState>(
        builder: (context, appState, child) => MaterialApp.router(
          theme: AppTheme.light,
          routerConfig: _router,
          locale: Locale(appState.languageCode),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
  }
}
