import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconly/iconly.dart';
import 'package:smart_home/core/common/widgets/custom_loading_indicator.dart';
import 'package:smart_home/core/common/widgets/rounded_rectangular_button.dart';
import 'package:smart_home/core/resources/colors.dart';
import 'package:smart_home/core/utils/core_utils.dart';
import 'package:smart_home/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:smart_home/features/auth/presentation/views/login_screen.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key, required this.email});

  final String email;

  static const routeName = '/verify-otp';

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  static const gapH40 = SizedBox(height: 40);
  static const gapH10 = SizedBox(height: 10);
  static const padding16 = EdgeInsets.all(16);

  String otp = '';

  void _verifyOtp() {
    FocusManager.instance.primaryFocus?.unfocus();
    context.read<AuthCubit>().verifyOtp(email: widget.email, otp: otp);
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
          padding: padding16,
          child: Column(
            children: [
              // text
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Verify OTP',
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
                  'Enter your OTP to verify your account',
                  overflow: TextOverflow.visible,
                  style: GoogleFonts.robotoSlab(
                    fontSize: 12,
                    color: Colours.textGrey,
                  ),
                ),
              ),

              gapH40,

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    OtpTextField(
                      numberOfFields: 6,
                      borderColor: Colors.red,
                      focusedBorderColor: Colours.primaryColor,
                      showFieldAsBox: true,
                      onSubmit: (String otp) {
                        this.otp = otp;
                      },
                    ),
                  ],
                ),
              ),

              gapH40,

              BlocConsumer<AuthCubit, AuthState>(
                listener: (context, state) {
                  if (state is Error) {
                    CoreUtils.showSnackBar(
                      context: context,
                      message: state.message,
                      statusCode: state.statusCode,
                      backgroundColor: Colors.red,
                    );
                  } else if (state is SignedUp) {
                    CoreUtils.showSnackBar(
                      context: context,
                      message: 'Account create successfully',
                      statusCode: 201,
                      backgroundColor: Colours.accentColor,
                    );
                    Navigator.pushReplacementNamed(context, '/');
                  }
                },
                builder: (context, state) {
                  if (state is AuthLoading) {
                    return const CustomLoadingIndicator();
                  }
                  return RoundedRectangularButton(
                    label: 'Verify otp',
                    onPressed: _verifyOtp,
                  );
                },
              ),

            ],
          ),
        ),
      ),
    );
  }
}
