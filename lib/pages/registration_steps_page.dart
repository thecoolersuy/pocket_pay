import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_pay/widgets/button_widget.dart';
import 'package:pocket_pay/widgets/curved_appbar_widget.dart';
import 'package:pocket_pay/widgets/text_form_field_widget.dart';

class RegistrationStepsPage extends StatefulWidget {
  const RegistrationStepsPage({super.key});

  @override
  State<RegistrationStepsPage> createState() => _RegistrationStepsPageState();
}

class _RegistrationStepsPageState extends State<RegistrationStepsPage> {
  final _globalKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F7F8),
      body: Stack(
        children: [
          const CurvedAppBar(title: "Register"),
          SingleChildScrollView(
            padding: .fromLTRB(16, 115, 16, 24),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: .all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: .circular(16),
                  ),
                  child: Form(
                    key: _globalKey,
                    child: Column(
                      mainAxisSize: .min,
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          "Personal information",
                          style: GoogleFonts.inter(
                            fontSize: 20,
                            fontWeight: .w600,
                            color: Color(0xFF24262A),
                          ),
                        ),
                        SizedBox(height: 30),
                        CustomTextFormField(
                          labelText: "First Name",
                          hintText: "Enter your firstname",
                          errorMessage:
                              "Please enter your first name to continue",
                        ),
                        SizedBox(height: 30),
                        CustomTextFormField(
                          labelText: "Last Name",
                          hintText: "Enter your lastname",
                          errorMessage:
                              "Please enter your last name to continue",
                        ),
                        SizedBox(height: 30),
                        CustomTextFormField(
                          labelText: "Username",
                          hintText: "Enter your username",
                          errorMessage:
                              "Please enter your username to continue",
                        ),
                        SizedBox(height: 30),
                        CustomTextFormField(
                          labelText: "Email",
                          hintText: "e.g. user@example.com",
                          errorMessage:
                              "Please enter your email address to continue",
                        ),
                      ],
                    ),
                  ),
                ),
                ButtonWidget(text: "Continue", onPressed: () {}),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
