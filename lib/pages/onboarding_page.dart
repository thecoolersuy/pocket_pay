import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_pay/models/onboarding_item.dart';
import 'package:pocket_pay/pages/registration_page.dart';
import 'package:pocket_pay/widgets/logo_widget.dart';
import 'package:pocket_pay/widgets/onboarding_slide_widget.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  List<OnboardingItem> items =  [
    OnboardingItem(image: "assets/images/onboarding_one.png", title: "Send and request money" , description: "Load your wallet, send money, or request a payment using a PocketPay ID."),
    OnboardingItem(image: "assets/images/onboarding_two.png", title: "Save for your goals" , description: "Create goals and save money towards goals that matter to you."),
    OnboardingItem(image: "assets/images/onboarding_three.png", title: "Budget creation and spending tracking" , description: "Track your spending, set a budget, and control your spending habit")
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                    children:[
                      Image.asset(
                        "assets/images/splash_logo.png",
                        width: 40,
                        height: 40,
                      ),
                      Logo(color: Color(0xFF2A61EE), size: 24)
                    ]
                ),
                ElevatedButton(onPressed: (){
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> const RegistrationPage()));
                }, child: Text("Skip",style: GoogleFonts.notoSansSymbols(
                  color: Color(0xFF2A61EE),
                  fontSize: 20,
                  fontWeight: FontWeight.normal
                ),))
              ],
            ),
            Expanded(
                child: PageView.builder(
                  itemCount: items.length,
                    itemBuilder:(context,index){
                      final item = items[index];
                      return OnboardingSlide(item: item);
                    }
                )
            )
          ],
        ),
      ),
    );
  }
}
