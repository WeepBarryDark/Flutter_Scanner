import 'package:flutter/material.dart';
import 'core/routes/app_router.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Worx_Companion - Vistor Management',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,          // Default theme
      routerConfig: AppRouter.router,      // Routing/Navigation List
    );
  }
}
