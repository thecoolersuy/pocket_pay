import 'package:flutter/material.dart';
import 'package:pocket_pay/pages/splash_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        fontFamily: "Noto Sans Regular",
      ),
      debugShowCheckedModeBanner: false,
      home: const SplashPage(),
    );
  }
}
