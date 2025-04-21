import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smart_home/core/common/widgets/IField.dart';
import 'package:smart_home/core/resources/colors.dart';

class IFormField extends StatelessWidget {
  const IFormField({
    required this.controller,
    required this.label,
    required this.hintText,
    required this.textInputType,
    this.suffixIcon,
    this.prefixIcon,
    super.key,
    this.obscureText = false,
  });

  final TextEditingController controller;
  final String label;
  final String hintText;
  final TextInputType textInputType;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final bool obscureText;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 5),
          child: Text(
            label,
            style: GoogleFonts.robotoSlab(
              color: Colours.textGrey,
            ),
          ),
        ),

        IField(
          controller: controller,
          hintText: hintText,
          keyboardType: textInputType,
          suffixIcon: suffixIcon,
          prefixIcon: prefixIcon,
          obscureText: obscureText,
        ),
      ],
    );
  }
}
