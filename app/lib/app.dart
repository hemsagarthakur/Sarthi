import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'routes/app_router.dart';
import 'theme/app_theme.dart';

class SarthiApp extends StatefulWidget {
  const SarthiApp({super.key});

  @override
  State<SarthiApp> createState() => _SarthiAppState();
}

class _SarthiAppState extends State<SarthiApp> {
  late final GoRouter _router = AppRouter.createRouter();

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(theme: AppTheme.light, routerConfig: _router);
  }
}
