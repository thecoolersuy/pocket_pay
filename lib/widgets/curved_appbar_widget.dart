import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

class CurvedAppBar extends StatelessWidget {
  final String? title;
  final Widget? child;
  final double height;
  const new({super.key, this.title, this.child, this.height = 220});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: height,
          decoration: BoxDecoration(
            color: Color(0xFF2A61EE),
            borderRadius: BorderRadius.only(
              bottomLeft: .circular(22),
              bottomRight: .circular(22),
            ),
          ),
          child: SafeArea(
            child: Text(
              title ?? "",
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
