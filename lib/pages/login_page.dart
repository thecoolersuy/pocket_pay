import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:pocket_pay/pages/dashboard_page.dart';
import 'package:pocket_pay/widgets/logo_widget.dart';
import 'package:pocket_pay/widgets/custom_text_field_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _globalKey = GlobalKey<FormState>();
  final _emailPhoneController = TextEditingController();
  final _pinController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Color(0xFFFFFFFF),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xFF2A61EE),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: .fromLTRB(24, 10, 24, 10),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Logo(
                          color: Colors.white,
                          size: 32,
                        ),
                        SizedBox(
                          height: 25,
                        ),
                        Text(
                          "Login",
                          style: TextStyle(
                            fontFamily: "Noto Sans SemiBold",
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          "Login to your PocketPay account",
                          style: TextStyle(
                            fontFamily: "Noto Sans Regular",
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 2,
                ),
                child: Form(
                  key: _globalKey,
                  child: Column(
                    children: [
                      SizedBox(
                        height: 30,
                      ),
                      CustomTextFormField(
                        controller: _emailPhoneController,
                        labelText: "Email or Phone Number",
                        hintText: "Enter your phone number",
                        errorMessage: "Please enter your email or phone number",
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      CustomTextFormField(
                        controller: _pinController,
                        labelText: "PIN",
                        hintText: "Enter your PIN code",
                        errorMessage: "Please enter a PIN to continue",
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF2A61EE),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () {
                            if (_globalKey.currentState!.validate()) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const DashboardPage(),
                                ),
                              );
                            }
                          },
                          child: Text(
                            "Continue",
                            style: TextStyle(
                              fontFamily: "Noto Sans Medium",
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
