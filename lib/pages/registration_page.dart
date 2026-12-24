import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:pocket_pay/pages/login_page.dart';
import 'package:pocket_pay/pages/registration_steps_page.dart';
import 'package:pocket_pay/widgets/logo_widget.dart';
import 'package:pocket_pay/widgets/custom_text_field_widget.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  Country? _selectedCountry;
  final TextEditingController _countryController = TextEditingController();
  final _globalKey = GlobalKey<FormState>();

  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _countryController.dispose();
    super.dispose();
  }

  void _openCountryPicker() {
    showCountryPicker(
      context: context,
      countryListTheme: CountryListThemeData(
        flagSize: 25,
        backgroundColor: Colors.white,
        textStyle: TextStyle(
          fontFamily: "Noto Sans Regular",
          fontSize: 16,
          color: Colors.black87,
        ),
        bottomSheetHeight: 500,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        inputDecoration: InputDecoration(
          hintText: "Select a country",
          prefixIcon: Icon(Icons.search),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
      onSelect: (Country country) {
        setState(() {
          _selectedCountry = country;
          _countryController.text = country.name;
        });
      },
    );
  }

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
                decoration: BoxDecoration(color: Color(0xFF2A61EE)),
                child: SafeArea(
                  child: Padding(
                    padding: .fromLTRB(24, 10, 24, 10),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Logo(color: Colors.white, size: 32),
                        SizedBox(height: 25),
                        Text(
                          "Registration",
                          style: TextStyle(
                            fontFamily: "Noto Sans SemiBold",
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          "Join today and simplify your digital wallet",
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
                      SizedBox(height: 30),
                      TextFormField(
                        controller: _countryController,
                        onTap: _openCountryPicker,
                        readOnly: true,
                        decoration: InputDecoration(
                          labelText: "Country",
                          labelStyle: TextStyle(
                            fontFamily: "Noto Sans Regular",
                            color: Color(0xFF737373),
                            fontSize: 19,
                            fontWeight: FontWeight.normal,
                          ),
                          hintText: "Select a country",
                          hintStyle: TextStyle(
                            fontFamily: "Noto Sans Regular",
                            color: Color(0xFF737373),
                            fontSize: 18,
                            fontWeight: FontWeight.normal,
                          ),
                          prefixIcon: _selectedCountry != null
                              ? Padding(
                                  padding: .only(left: 18, right: 8, top: 7),
                                  child: Text(
                                    _selectedCountry!.flagEmoji,
                                    style: TextStyle(fontSize: 23),
                                  ),
                                )
                              : null,
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          filled: true,
                          fillColor: Color(0xFFFFFFFF),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 18,
                          ),

                          suffixIcon: const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: Color(0xFF808285),
                          ),

                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0xFFE8E8E8),
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),

                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0xFFE8E8E8),
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0xFFE8E8E8),
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      CustomTextFormField(
                        controller: _phoneController,
                        labelText: "Phone Number",
                        hintText:
                            "+${_selectedCountry?.phoneCode ?? '1'} | PhoneNumber",
                        errorMessage: "Please enter your phone number",
                      ),
                      SizedBox(height: 20),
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
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const RegistrationStepsPage(),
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
