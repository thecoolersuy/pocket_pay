import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:pocket_pay/models/onboarding_item.dart';
import 'package:pocket_pay/pages/login_page.dart';
import 'package:pocket_pay/pages/registration_page.dart';
import 'package:pocket_pay/widgets/dot_indicator_widget.dart';
import 'package:pocket_pay/widgets/logo_widget.dart';
import 'package:pocket_pay/widgets/onboarding_slide_widget.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  List<OnboardingItem> items = [
    OnboardingItem(
      image: "assets/images/onboarding_one.png",
      title: "Send and request money",
      description: "Load your wallet, send money, or request a payment using a PocketPay ID.",
    ),
    OnboardingItem(
      image: "assets/images/onboarding_four.png",
      title: "Save money for your created goals",
      description:
          "Create goals and save money towards goals that matter to you.",
    ),
    OnboardingItem(
      image: "assets/images/onboarding_three.png",
      title: "Budget creation and spending tracking",
      description:
          "Track your spending, set a budget, and control your spending habit",
    ),
  ];

  int currentIndex = 0;
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Stack(
                children: [
                  Row(
                    mainAxisAlignment: .center,
                    children: [
                      Image.asset(
                        "assets/images/splash_logo.png",
                        width: 40,
                        height: 40,
                      ),
                      Logo(color: Color(0xFF2A61EE), size: 24),
                    ],
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => RegistrationPage(),
                          ),
                        );
                      },
                      child: Text(
                        "Skip",
                        style: TextStyle(
                          fontFamily: "Noto Sans SemiBold",
                          color: Color(0xFF2A61EE),
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 620,
              child: PageView.builder(
                controller: _pageController,
                itemCount: items.length,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  final item = items[index];
                  return OnboardingSlide(item: item);
                },
              ),
            ),
            SizedBox(
              height: 30,
            ),
            Row(
              mainAxisAlignment: .center,
              children: List.generate(
                items.length,
                (index) => DotIndicator(isActive: currentIndex == index),
              ),
            ),
            SizedBox(
              height: 40,
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(24, 24, 24, 16),
              child: Row(
                children: [
                  SizedBox(
                    width: 180,
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFEFEFEF),
                        shape: RoundedRectangleBorder(
                          borderRadius: .circular(8),
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => LoginPage()),
                        );
                      },
                      child: Text(
                        "Login",
                        style: TextStyle(
                          fontFamily: "Noto Sans SemiBold",
                          color: Color(0xFF141C2C),
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  SizedBox(
                    width: 180,
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF2A61EE),
                        shape: RoundedRectangleBorder(
                          borderRadius: .circular(8),
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          if (currentIndex < items.length - 1) {
                            _pageController.nextPage(
                              duration: Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          } else {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => RegistrationPage(),
                              ),
                            );
                          }
                        });
                      },
                      child: Text(
                        "Next",
                        style: TextStyle(
                          fontFamily: "Noto Sans SemiBold",
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
