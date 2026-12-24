import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:pocket_pay/widgets/custom_text_field_widget.dart';

class PinSetupStep extends StatefulWidget {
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
  State<PinSetupStep> createState() => _PinSetupStepState();
}

class _PinSetupStepState extends State<PinSetupStep> {
  bool isPasswordObscure = true;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .start,
        children: [
          Text(
            "Setup PIN",
            style: TextStyle(
              fontFamily: "Noto Sans SemiBold",
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Color(0xFF24262A),
            ),
          ),
          SizedBox(height: 25),
          CustomTextFormField(
            controller: widget.pinController,
            labelText: "New PIN",
            hintText: "Enter your PIN",
            errorMessage: "Please enter your PIN to continue",
            isObscure: isPasswordObscure,
            suffixIcon: IconButton(
              onPressed: () {
                setState(() {
                  isPasswordObscure = !isPasswordObscure;
                });
              },
              icon: Padding(
                padding: .only(right: 15),
                child: Image.asset(
                  isPasswordObscure
                      ? "assets/icons/unhide.png"
                      : "assets/icons/hide.png",
                  width: 25,
                  height: 25,
                ),
              ),
            ),
          ),
          SizedBox(height: 24),
          CustomTextFormField(
            controller: widget.confirmPinController,
            labelText: "Confirm PIN",
            hintText: "Enter your confirmation PIN",
            errorMessage: "Please enter your confirmation PIN to continue",
            isObscure: isPasswordObscure,
            suffixIcon: IconButton(
              onPressed: () {
                setState(() {
                  isPasswordObscure = !isPasswordObscure;
                });
              },
              icon: Padding(
                padding: .only(right: 15),
                child: Image.asset(
                  isPasswordObscure
                      ? "assets/icons/unhide.png"
                      : "assets/icons/hide.png",
                  width: 25,
                  height: 25,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
