import 'package:flutter/widgets.dart';
import 'package:pocket_pay/widgets/curved_appbar_widget.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: CurvedAppBar(title: "Settings Page"),
    );
  }
}
