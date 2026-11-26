import 'package:flutter/material.dart';

import 'screens/common/foundation_screen.dart';
import 'theme/app_theme.dart';

class SarthiApp extends StatelessWidget {
  const SarthiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(theme: AppTheme.light, home: const FoundationScreen());
  }
}
