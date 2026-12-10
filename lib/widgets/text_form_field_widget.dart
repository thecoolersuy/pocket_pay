import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextFormField extends StatelessWidget {
  final String labelText;
  final String hintText;
  final String errorMessage;
  const CustomTextFormField({
    super.key,
    required this.labelText,
    required this.hintText,
    required this.errorMessage,
  });

  String? validateValues(String? value){
     if(value == null || value.isEmpty){
       return errorMessage;
     }
     return null;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
          labelText: labelText,
          labelStyle: GoogleFonts.inter(
              color: Color(0xFF737373),
              fontSize: 19,
              fontWeight: FontWeight.normal
          ),
          hintText: hintText,
          hintStyle: GoogleFonts.inter(
              color: Color(0xFF737373),
              fontSize: 18,
              fontWeight: FontWeight.normal
          ),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          filled: true,
          fillColor: Color(0xFFFFFFFF),
          contentPadding: const EdgeInsets.symmetric(horizontal:16, vertical: 18),

          border: OutlineInputBorder(
              borderSide: BorderSide(
                  color: Color(0xFFE8E8E8),
                  width: 2
              ),
              borderRadius: BorderRadius.circular(12)
          ),

          enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                  color: Color(0xFFE8E8E8),
                  width: 2
              ),
              borderRadius: BorderRadius.circular(12)
          ),

          focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                  color: Color(0xFFE8E8E8),
                  width: 2
              ),
              borderRadius: BorderRadius.circular(12)
          ),
          errorBorder: OutlineInputBorder(
             borderSide: BorderSide(
               color: Colors.red,
               width: 2
             ),
            borderRadius: BorderRadius.circular(12)
          ),
          focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: Colors.red,
                width: 2
              ),
            borderRadius: BorderRadius.circular(12)
          )
      ),
      validator: validateValues,
    );
  }
}