import 'package:flutter/widgets.dart';

class DashboardActionWidget extends StatelessWidget {
  final String text;
  final String imageUrl;
  const DashboardActionWidget({
    super.key,
    required this.text,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          imageUrl,
          width: 32,
          height: 32,
        ),
        SizedBox(
          height: 6,
        ),
        Text(
          text,
          style: TextStyle(
            fontFamily: "Noto Sans SemiBold",
            color: Color(0xFF454545),
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
