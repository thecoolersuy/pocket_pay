import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_pay/widgets/custom_text_field_widget.dart';

class PinSetupStep extends StatelessWidget {
  final TextEditingController pinController;
  final TextEditingController confirmPinController;
  final GlobalKey<FormState> formKey;

  const PinSetupStep({
    super.key,
    required this.pinController,
    required this.confirmPinController,
    required this.formKey,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .start,
        children: [
          Text(
            "Setup PIN",
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: .w600,
              color: Color(0xFF24262A),
            ),
          ),
          SizedBox(height: 25),
          CustomTextFormField(
            controller: pinController,
            labelText: "New PIN",
            hintText: "Enter your PIN",
            errorMessage: "Please enter your PIN to continue",
            isObscure: true,
          ),
          SizedBox(height: 24),
          CustomTextFormField(
            controller: confirmPinController,
            labelText: "Confirm PIN",
            hintText: "Enter your confirmation PIN",
            errorMessage: "Please enter your confirmation PIN to continue",
            isObscure: true,
          ),
        ],
      ),
    );
  }
}
