import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'config/app_config.dart';
import 'l10n/generated/app_localizations.dart';
import 'providers/app_state.dart';
import 'routes/app_router.dart';
import 'services/api_client.dart';
import 'services/secure_token_store.dart';
import 'theme/app_theme.dart';

class SarthiApp extends StatefulWidget {
  /// When supplied, [appState] is owned and disposed by the root widget.
  const SarthiApp({super.key, this.appState});

  final AppState? appState;

  @override
  State<SarthiApp> createState() => _SarthiAppState();
}

class _SarthiAppState extends State<SarthiApp> {
  late final AppState _appState = widget.appState ?? AppState();
  late final AppConfig _config = AppConfig.fromEnvironment();
  late final ApiClient _apiClient = ApiClient(_config);
  late final SecureTokenStore _tokenStore = SecureTokenStore();
  late final GoRouter _router = AppRouter.createRouter();

  @override
  void dispose() {
    _router.dispose();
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
