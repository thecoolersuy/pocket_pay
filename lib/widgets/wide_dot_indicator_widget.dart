import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class WideDotIndicatorWidget extends StatelessWidget {
  final bool isActive;
  const WideDotIndicatorWidget({super.key, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 200),
      margin: .symmetric(horizontal: 4),
      height: 8,
      width: 110,
      decoration: BoxDecoration(
        color: isActive ? Color(0xFF24262A) : Color(0xFFE2E4E8),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
