import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'config/theme/app_theme.dart';
import 'config/routes/app_routes.dart';
import 'providers/theme_provider.dart';
import 'providers/branding_provider.dart';

class NexHireApp extends ConsumerWidget {
  const NexHireApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    // Observe branding but don't let it swap the MaterialApp
    final brandingAsync = ref.watch(brandingProvider);

    return MaterialApp(
      title: 'NexHire',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      initialRoute: AppRoutes.splash,
      routes: AppRoutes.routes,
      onGenerateRoute: AppRoutes.generateRoute,
      // Handle loading/error branding at the top level UI if needed, 
      // but keep MaterialApp itself stable.
    );
  }
}
