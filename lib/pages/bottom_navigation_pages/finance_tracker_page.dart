import 'package:flutter/widgets.dart';
import 'package:pocket_pay/widgets/curved_appbar_widget.dart';

class FinanceTrackerPage extends StatelessWidget {
  const FinanceTrackerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: CurvedAppBar(title: "Finance Tracker"),
    );
  }
}
