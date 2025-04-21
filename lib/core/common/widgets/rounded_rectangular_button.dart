import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smart_home/core/extensions/context_extensions.dart';
import 'package:smart_home/core/resources/colors.dart';

class RoundedRectangularButton extends StatelessWidget {
  const RoundedRectangularButton({
    required this.label,
    required this.onPressed,
    super.key,
    this.buttonColor = Colours.primaryColor,
    this.labelColor = Colors.white,
  });

  final String label;
  final VoidCallback onPressed;
  final Color? buttonColor;
  final Color? labelColor;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        width: context.width * 1,
        height: 50,
        decoration: BoxDecoration(
          color: buttonColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            label,
            style: GoogleFonts.robotoSlab(
              fontWeight: FontWeight.w400,
              color: Colors.white,
              fontSize: 16,

            ),
          ),
        ),
      ),
    );
  }
}
