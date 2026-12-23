import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_pay/pages/dashboard_page.dart';
import 'package:pocket_pay/pages/login_page.dart';
import 'package:pocket_pay/widgets/address_info_step_widget.dart';
import 'package:pocket_pay/widgets/button_widget.dart';
import 'package:pocket_pay/widgets/curved_appbar_widget.dart';
import 'package:pocket_pay/widgets/personal_info_step_widget.dart';
import 'package:pocket_pay/widgets/pin_setup_step_widget.dart';
import 'package:pocket_pay/widgets/custom_text_field_widget.dart';
import 'package:pocket_pay/widgets/wide_dot_indicator_widget.dart';

class RegistrationStepsPage extends StatefulWidget {
  const RegistrationStepsPage({super.key});

  @override
  State<RegistrationStepsPage> createState() => _RegistrationStepsPageState();
}

class _RegistrationStepsPageState extends State<RegistrationStepsPage> {
  final _globalKey = GlobalKey<FormState>();
  final registrationSteps = 3;
  int _currentStep = 0;

  final _firstStepKey = GlobalKey<FormState>();
  final _secondStepKey = GlobalKey<FormState>();
  final _thirdStepKey = GlobalKey<FormState>();

  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _userNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();
  final _districtController = TextEditingController();
  final _cityController = TextEditingController();
  final _zipCodeController = TextEditingController();
  final _pinController = TextEditingController();
  final _confirmPinController = TextEditingController();

  void _onContinuePressed() {
    setState(() {
      if (_currentStep == 0 && _globalKey.currentState!.validate()) {
        setState(() => _currentStep = 1);
      } else if (_currentStep == 1 && _globalKey.currentState!.validate()) {
        setState(() => _currentStep = 2);
      } else if (_currentStep == 2 && _globalKey.currentState!.validate()) {
        setState(() => _currentStep = 3);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => DashboardPage()),
        );
      }
    });
  }

  Widget _buildCurrentStepForm() {
    switch (_currentStep) {
      case 0:
        return PersonalInfoStep(
          firstNameController: _firstNameController,
          lastNameController: _lastNameController,
          userNameController: _userNameController,
          emailController: _emailController,
          formKey: _globalKey,
        );
      case 1:
        return AddressInfoStep(
          addressController: _addressController,
          districtController: _districtController,
          cityController: _cityController,
          zipCodeController: _zipCodeController,
          formKey: _globalKey,
        );
      default:
        return PinSetupStep(
          pinController: _pinController,
          confirmPinController: _confirmPinController,
          formKey: _globalKey,
        );
    }
  }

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
                  child: Column(
                    mainAxisSize: .min,
                    crossAxisAlignment: .start,
                    children: [
                      Row(
                        children: List.generate(
                          registrationSteps,
                          (index) => WideDotIndicatorWidget(
                            isActive: _currentStep == index,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      _buildCurrentStepForm(),
                    ],
                  ),
                ),
                SizedBox(height: 25),
                ButtonWidget(
                  text: "Continue",
                  onPressed: () => _onContinuePressed(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
