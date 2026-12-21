import 'package:flutter/widgets.dart';

class WideDotIndicatorWidget extends StatelessWidget {
  const WideDotIndicatorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 200),
      margin: .symmetric(horizontal: 4),
      height: 8,
      width: 110,
      decoration: BoxDecoration(
        color: Color(0xFF24262A),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
