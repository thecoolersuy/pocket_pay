import 'package:flutter/widgets.dart';
import 'package:pocket_pay/widgets/custom_text_field_widget.dart';
import 'package:pocket_pay/widgets/wide_dot_indicator_widget.dart';

class PersonalInfoStep extends StatelessWidget {
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController userNameController;
  final TextEditingController emailController;
  final GlobalKey<FormState> formKey;

  const PersonalInfoStep({
    super.key,
    required this.firstNameController,
    required this.lastNameController,
    required this.userNameController,
    required this.emailController,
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
            "Personal information",
            style: TextStyle(
              fontFamily: "Noto Sans SemiBold",
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Color(0xFF24262A),
            ),
          ),
          SizedBox(height: 25),
          CustomTextFormField(
            controller: firstNameController,
            labelText: "First Name",
            hintText: "Enter your firstname",
            errorMessage: "Please enter your first name to continue",
          ),
          SizedBox(height: 24),
          CustomTextFormField(
            controller: lastNameController,
            labelText: "Last Name",
            hintText: "Enter your lastname",
            errorMessage: "Please enter your last name to continue",
          ),
          SizedBox(height: 24),
          CustomTextFormField(
            controller: userNameController,
            labelText: "Username",
            hintText: "Enter your username",
            errorMessage: "Please enter your username to continue",
          ),
          SizedBox(height: 24),
          CustomTextFormField(
            controller: emailController,
            labelText: "Email",
            hintText: "e.g. user@example.com",
            errorMessage: "Please enter your email address to continue",
          ),
        ],
      ),
    );
  }
}
