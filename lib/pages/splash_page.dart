import 'package:flutter/material.dart';
import 'package:pocket_pay/pages/onboarding_page.dart';
import 'package:pocket_pay/pages/registration_page.dart';
import 'package:pocket_pay/widgets/logo_widget.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

  @override
  void initState(){
    super.initState();
    _navigateToRegistration();
  }

  Future<void> _navigateToRegistration() async{
    await Future.delayed(const Duration(seconds:2));

    if(!mounted) return;

    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> OnboardingPage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/splash_logo.png",
              width: 60,
              height: 60,
            ),
            const SizedBox(width: 12),
            Logo(color: Color(0xFF2A61EE),size: 40,),
          ],
        ),
      ),
    );
  }
}


