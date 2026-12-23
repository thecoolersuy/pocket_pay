import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

class DashboardActionWidget extends StatelessWidget {
  final String text;
  final String imageUrl;
  const new({super.key, required this.text, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          imageUrl,
          width: 30,
          height: 30,
        ),
        Text(
          text,
          style: GoogleFonts.notoSansSymbols(
            color: Color(0xFF454545),
            fontSize: 15,
            fontWeight: .w600,
          ),
        ),
      ],
    );
  }
}
