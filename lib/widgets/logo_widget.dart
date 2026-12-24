import 'package:flutter/widgets.dart';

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
        style: TextStyle(
          fontFamily: "Noto Sans Medium",
          color: color,
          fontSize: size,
        ),
        children: <TextSpan>[
          TextSpan(
            text: 'Pay',
            style: TextStyle(
              fontFamily: "Noto Sans Black",
              fontStyle: .italic,
              color: color,
              fontSize: size,
            ),
          ),
        ],
      ),
    );
  }
}
