import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smart_home/core/extensions/context_extensions.dart';
import 'package:smart_home/core/resources/colors.dart';
import 'package:smart_home/features/on_boarding/domain/entities/page_content.dart';

class OnBoardingBody extends StatelessWidget {
  const OnBoardingBody(
      {required this.pageContent, required this.pageIndex, super.key});

  final PageContent pageContent;
  final int pageIndex;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          pageContent.image,
          height: context.height * 0.4,
        ),
        Padding(
          padding: const EdgeInsets.all(20).copyWith(bottom: 0, top: 0),
          child: Column(
            children: [
              Text(
                pageContent.title,
                textAlign: TextAlign.center,
                style: GoogleFonts.robotoSlab(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: context.height * .02,
              ),
              Text(
                pageContent.description,
                textAlign: TextAlign.center,
                style: GoogleFonts.playfairDisplay(
                    fontSize: 14, color: Colours.textNeutral),
              ),
              SizedBox(
                height: context.height * .05,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
