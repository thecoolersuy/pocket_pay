import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class DotIndicator extends StatelessWidget {

  final bool isActive;

  const DotIndicator({super.key, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
        duration: Duration(milliseconds: 300),
        margin: EdgeInsets.symmetric(horizontal: 4),
        height:8,
        width: isActive ? 24 : 8,
        decoration: BoxDecoration(
          color: isActive ? Color(0xFF2A61EE) : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(4)
        ),
    );
  }
}
