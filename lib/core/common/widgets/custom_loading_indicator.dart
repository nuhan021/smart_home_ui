import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:smart_home/core/resources/colors.dart';

class CustomLoadingIndicator extends StatelessWidget {
  const CustomLoadingIndicator({super.key, this.iColor = Colours.primaryColor});

  final Color? iColor;

  @override
  Widget build(BuildContext context) {
    return Center(
      child:
          LoadingAnimationWidget.hexagonDots(color: iColor!, size: 40),
    );
  }
}
