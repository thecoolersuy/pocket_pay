import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_pay/widgets/logo_widget.dart';

class LoginPage extends StatelessWidget {
  const new({super.key});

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
                        Logo(color: Colors.white,size: 32,),
                        SizedBox(height: 25,),
                        Text("Registration", style:GoogleFonts.notoSansSymbols(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.w600,
                        )),
                        Text("Join today and simplify your digital wallet",style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.normal
                        ))
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical:2),
                child: Column(
                  children: [
                    SizedBox(height: 30,),
                    TextFormField(
                      readOnly: true,
                      decoration: InputDecoration(
                        labelText: "Country",
                        labelStyle: GoogleFonts.inter(
                          color: Color(0xFF737373),
                          fontSize: 19,
                          fontWeight: FontWeight.normal
                        ),
                        hintText: "Select a country",
                        hintStyle: GoogleFonts.inter(
                          color: Color(0xFF737373),
                          fontSize: 18,
                          fontWeight: FontWeight.normal
                        ),
                        floatingLabelBehavior: FloatingLabelBehavior.always,
                        filled: true,
                        fillColor: Color(0xFFFFFFFF),
                        contentPadding: const EdgeInsets.symmetric(horizontal:16, vertical: 18),

                        suffixIcon: const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: Color(0xFF808285),
                        ),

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
                        )
                      ),
                    ),
                    SizedBox(height: 20,),
                    TextFormField(
                      readOnly: true,
                      decoration: InputDecoration(
                          labelText: "Phone Number",
                          labelStyle: GoogleFonts.inter(
                              color: Color(0xFF737373),
                              fontSize: 19,
                              fontWeight: FontWeight.normal
                          ),
                          hintText: "+1 | Phone Number",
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
                          )
                      ),
                    ),
                    SizedBox(height: 20,),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                          style:ElevatedButton.styleFrom(
                             backgroundColor: Color(0xFF2A61EE),
                             shape: RoundedRectangleBorder(
                               borderRadius: BorderRadius.circular(10),
                             )
                          ),
                          onPressed: (){}, child: Text("Continue",style: GoogleFonts.inter(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: 16
                      ),)),
                    )
                  ],
                ),
              )
            ],
          ),
        )
      ),
    );
  }
}