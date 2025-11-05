import 'package:flutter/material.dart';

import 'package:worx_companion/core/constants/app_routes.dart';
import 'package:worx_companion/core/navigation/main_scaffold.dart';

import 'package:worx_companion/core/theme/app_theme.dart';
import 'package:worx_companion/features/dashboard/views/dashboard_page.dart';
import 'package:worx_companion/features/auth/views/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Worx_Companion - Vistor Management',
      theme: AppTheme.lightTheme,   
      
      // Initial route
      initialRoute: AppRoutes.login,

      // Named routes
      routes: {
        AppRoutes.login: (context) => const LoginPage(),
        AppRoutes.dahsboard: (context) => const MainScaffold(),
      },
    );
  }
}

