import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_pay/models/onboarding_item.dart';

class OnboardingSlide extends StatelessWidget {
  final OnboardingItem item;
  const OnboardingSlide(
      {super.key,required this.item}
      );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .all(30),
      child: Column(
          children: [
            Image.asset(
              item.image,
              width: 350,
              height: 350,
            ),
            Text(item.title, style: GoogleFonts.notoSansSymbols(
              fontWeight: .w600,
              fontSize: 32,
              color: Color(0xFF141C2C),
            ),),
            SizedBox(height: 15,),
            Text(item.description, style: GoogleFonts.notoSansSymbols(
              fontWeight: .normal,
              fontSize: 17,
              color: Color(0xFF4F5D73),
            ),),
          ],
        ),
    );
  }
}
