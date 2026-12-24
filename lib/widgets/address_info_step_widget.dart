import 'package:flutter/widgets.dart';
import 'package:pocket_pay/widgets/custom_text_field_widget.dart';

class AddressInfoStep extends StatelessWidget {
  final TextEditingController addressController;
  final TextEditingController districtController;
  final TextEditingController cityController;
  final TextEditingController zipCodeController;
  final GlobalKey<FormState> formKey;

  const AddressInfoStep({
    super.key,
    required this.addressController,
    required this.districtController,
    required this.cityController,
    required this.zipCodeController,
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
            "Address Information",
            style: TextStyle(
              fontFamily: "Noto Sans SemiBold",
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Color(0xFF24262A),
            ),
          ),
          SizedBox(height: 25),
          CustomTextFormField(
            controller: addressController,
            labelText: "Address",
            hintText: "Enter your address",
            errorMessage: "Please enter your address to continue",
          ),
          SizedBox(height: 24),
          CustomTextFormField(
            controller: districtController,
            labelText: "District",
            hintText: "Enter your district",
            errorMessage: "Please enter your district to continue",
          ),
          SizedBox(height: 24),
          CustomTextFormField(
            controller: cityController,
            labelText: "City",
            hintText: "Enter your city",
            errorMessage: "Please enter your city to continue",
          ),
          SizedBox(height: 24),
          CustomTextFormField(
            controller: zipCodeController,
            labelText: "Zip Code",
            hintText: "e.g. 30045",
            errorMessage: "Please enter your zipCode to continue",
          ),
        ],
      ),
    );
  }
}
