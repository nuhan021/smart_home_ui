import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconly/iconly.dart';
import 'package:smart_home/core/common/widgets/rounded_rectangular_button.dart';
import 'package:smart_home/core/resources/colors.dart';
import 'package:smart_home/features/auth/presentation/views/verify_otp_screen.dart';
import 'package:smart_home/features/auth/presentation/widgets/i_form_field.dart';

class ForgotPasswordEmailScreen extends StatefulWidget {
  const ForgotPasswordEmailScreen({super.key});
  static const routeName = '/forgot-password-email';

  @override
  State<ForgotPasswordEmailScreen> createState() =>
      _ForgotPasswordEmailScreenState();
}

class _ForgotPasswordEmailScreenState extends State<ForgotPasswordEmailScreen> {
  TextEditingController emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  static const gapH40 = SizedBox(height: 40);
  static const gapH10 = SizedBox(height: 10);
  static const padding16 = EdgeInsets.all(16);

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: () => Navigator.pop(context),
          child: const Icon(
            IconlyLight.arrow_left_2,
            color: Colours.textNeutral,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: padding16,
          child: Column(
            children: [
              // text
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Forgot password',
                  style: GoogleFonts.robotoSlab(
                    fontWeight: FontWeight.w700,
                    fontSize: 32,
                    color: Colours.textNeutral,
                  ),
                ),
              ),

              gapH10,

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Enter your email to get the code to reset your password',
                  overflow: TextOverflow.visible,
                  style: GoogleFonts.robotoSlab(
                    fontSize: 12,
                    color: Colours.textGrey,
                  ),
                ),
              ),

              gapH40,

              // forgot password form
              Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IFormField(
                      controller: emailController,
                      label: 'email',
                      hintText: 'Your email',
                      textInputType: TextInputType.emailAddress,
                    ),

                    gapH40,

                    // login button
                    RoundedRectangularButton(
                      label: 'Sent OTP',
                      onPressed: () {
                        FocusManager.instance.primaryFocus?.unfocus();
                        Navigator.pushNamed(context, VerifyOtpScreen.routeName);
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
