import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_pay/pages/bottom_navigation_pages/home_page.dart';
import 'package:pocket_pay/pages/dashboard_page.dart';
import 'package:pocket_pay/pages/login_page.dart';
import 'package:pocket_pay/pages/onboarding_page.dart';
import 'package:pocket_pay/pages/registration_page.dart';
import 'package:pocket_pay/pages/splash_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        fontFamily: GoogleFonts.notoSans().fontFamily,
        textTheme: GoogleFonts.notoSansTextTheme(),
      ),
      debugShowCheckedModeBanner: false,
      home: const DashboardPage(),
    );
  }
}
