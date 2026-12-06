import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

class Logo extends StatelessWidget {
  final Color color;
  final double size;
  const Logo({
    super.key,
    required this.color,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: "Pocket",
        style: GoogleFonts.notoSans(
          color:  color,
          fontSize: size,
        ),
        children: <TextSpan>[
          TextSpan(
            text: 'Pay',
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w800,
              fontStyle: FontStyle.italic,
              color:  color,
              fontSize: size,
            ),
          ),
        ],
      ),
    );
  }
}