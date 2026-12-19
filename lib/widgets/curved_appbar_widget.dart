import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

class CurvedAppBar extends StatelessWidget {
  final String title;
  const new({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 150,
          decoration: BoxDecoration(
            color: Color(0xFF2A61EE),
            borderRadius: BorderRadius.only(
              bottomLeft: .circular(22),
              bottomRight: .circular(22),
            ),
          ),
          child: SafeArea(
            child: Text(
              title,
              style: GoogleFonts.notoSansSymbols(
                color: Colors.white,
                fontSize: 22,
                fontWeight: .w500,
              ),
              textAlign: .center,
            ),
          ),
        ),
      ],
    );
  }
}
