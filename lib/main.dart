import 'package:flutter/material.dart';
//route
import 'package:worx_companion/core/constants/app_routes.dart';
import 'package:worx_companion/core/navigation/main_scaffold.dart';
//theme
import 'package:worx_companion/core/theme/app_theme.dart';
//dashboard and login
//import 'package:worx_companion/features/dashboard/views/dashboard_page.dart';
import 'package:worx_companion/features/auth/views/login_page.dart';
import 'package:worx_companion/features/visitor_kiosk/views/visitor_kiosk_page.dart';
//visitor log in setting
import 'package:worx_companion/features/visitor_setting/controllers/visitor_setting_controller.dart';
import 'package:worx_companion/features/visitor_setting/views/visitor_setting_page.dart';
import 'package:worx_companion/features/dashboard/models/site_item.dart'; // fake data
//visitor Option
////visitor sign in 
import 'package:worx_companion/features/visitor_sign_in/views/visitor_sign_in_page.dart';
import 'package:worx_companion/features/visitor_sign_out/views/visitor_sign_out_page.dart';
import 'package:worx_companion/features/visitor_deliveries/views/visitor_deliveries_page.dart';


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
        //admin - vistor log in site in
        AppRoutes.visitorSetting:  (context) => VisitorSettingPage( controller: VisitorSettingController(sites: demoSites), ),
        //visitor - dashboard
        AppRoutes.visitorKiosk:  (context) => const VisitorDashboard(),
        //visitor options 
        AppRoutes.visitorSignIn:  (context) => const VisitorSignInPage(),
        AppRoutes.visitorSignOut: (context) => const VisitorSignOutPage(),
        AppRoutes.visitorDeliveries:   (context) => const VisitorDeliveriesPage(),
      },
    );
  }
}

