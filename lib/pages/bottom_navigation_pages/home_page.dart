import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            height: 190,
            decoration: BoxDecoration(
              color: Color(0xFF2A61EE),
              borderRadius: BorderRadius.only(
                bottomLeft: .circular(22),
                bottomRight: .circular(22),
              ),
            ),
            child: SafeArea(
              child: Text(
                "Home Page",
                style: GoogleFonts.notoSansSymbols(
                  color: Color(0xFFFFFFFF),
                  fontSize: 22,
                  fontWeight: .w500,
                ),
                textAlign: .center,
              ),
            ),
          ),
          Positioned(
            top: 120,
            left: 20,
            right: 20,
            child: Container(
              height: 160,
              decoration: BoxDecoration(
                color: Color(0xFFFEFEFE),
                borderRadius: .circular(10),
              ),
              child: Padding(
                padding: .fromLTRB(40, 28, 40, 28),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      "Your wallet balance",
                      style: GoogleFonts.notoSansSymbols(
                        fontSize: 16,
                        fontWeight: .w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
