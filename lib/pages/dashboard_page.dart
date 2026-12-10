import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
          children: [
            Container(
              width: double.infinity,
              height: 150,
              decoration: BoxDecoration(
                color: Color(0xFF2A61EE),
                borderRadius: BorderRadius.only(bottomLeft: .circular(22), bottomRight: .circular(22)),
              ),
              child: SafeArea(
                  child: Text("Dashboard Page", style: GoogleFonts.notoSansSymbols(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: .w500
                  ),
                  textAlign: .center,
                  )
              )
            )
          ],
        ),
    );
  }
}
