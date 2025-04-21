import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconly/iconly.dart';
import 'package:smart_home/core/common/widgets/custom_loading_indicator.dart';
import 'package:smart_home/core/common/widgets/rounded_rectangular_button.dart';
import 'package:smart_home/core/resources/colors.dart';
import 'package:smart_home/core/utils/core_utils.dart';
import 'package:smart_home/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:smart_home/features/auth/presentation/views/verify_otp_screen.dart';
import 'package:smart_home/features/auth/presentation/widgets/i_form_field.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({
    required this.emailController,
    required this.passwordController,
    required this.retypePasswordController,
    required this.formKey,
    required this.nameController,
    super.key,
  });

  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController retypePasswordController;
  final GlobalKey<FormState> formKey;

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  bool obscurePassword = true;
  bool reObscurePassword = true;
  static const gapH25 = SizedBox(height: 20);
  static const gapH40 = SizedBox(height: 40);

  void _sentOtp() {
    FocusManager.instance.primaryFocus?.unfocus();
    if (widget.passwordController.text.trim() ==
        widget.retypePasswordController.text.trim()) {
      context.read<AuthCubit>().signUp(
        name: widget.nameController.text.trim(),
        email: widget.emailController.text.trim(),
        password: widget.passwordController.text.trim(),
      );
    } else {
      CoreUtils.showSnackBar(
        context: context,
        message: "Password don't match",
        statusCode: 500,
        backgroundColor: Colors.red,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // name text input
          IFormField(
            controller: widget.nameController,
            label: 'Name',
            hintText: 'your name',
            textInputType: TextInputType.emailAddress,
            prefixIcon: const Icon(IconlyLight.user),
          ),

          gapH25,

          // email text input
          IFormField(
            controller: widget.emailController,
            label: 'Email',
            hintText: 'example@email.com',
            textInputType: TextInputType.emailAddress,
            prefixIcon: const Icon(Icons.email_outlined),
          ),

          gapH25,

          // password text input
          IFormField(
            controller: widget.passwordController,
            label: 'Password',
            hintText: 'password',
            textInputType: TextInputType.visiblePassword,
            obscureText: obscurePassword,
            suffixIcon: IconButton(
              onPressed: () {
                setState(() {
                  obscurePassword = !obscurePassword;
                });
              },
              icon: Icon(
                obscurePassword ? IconlyLight.show : IconlyLight.hide,
                color: Colors.grey,
              ),
            ),
            prefixIcon: const Icon(IconlyLight.password),
          ),

          gapH25,

          // re-password text input
          IFormField(
            controller: widget.retypePasswordController,
            label: 'Re-type password',
            hintText: 'retype password',
            textInputType: TextInputType.visiblePassword,
            obscureText: reObscurePassword,
            suffixIcon: IconButton(
              onPressed: () {
                setState(() {
                  reObscurePassword = !reObscurePassword;
                });
              },
              icon: Icon(
                reObscurePassword ? IconlyLight.show : IconlyLight.hide,
                color: Colors.grey,
              ),
            ),
            prefixIcon: const Icon(IconlyLight.password),
          ),

          gapH40,

          // signup button
          BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state is Error) {
                CoreUtils.showSnackBar(
                  context: context,
                  message: state.message,
                  statusCode: state.statusCode,
                  backgroundColor: Colors.red,
                );
              } else if (state is OtpSent) {
                CoreUtils.showSnackBar(
                  context: context,
                  message: 'Otp sent successfully',
                  statusCode: 206,
                  backgroundColor: Colours.accentColor,
                );

                Navigator.pushReplacementNamed(
                  context,
                  VerifyOtpScreen.routeName,
                  arguments: {'email': widget.emailController.text.trim()},
                );
              }
            },
            builder: (context, state) {
              if (state is AuthLoading) {
                return const CustomLoadingIndicator();
              }
              return RoundedRectangularButton(
                label: 'Register',
                onPressed: _sentOtp,
              );
            },
          ),
        ],
      ),
    );
  }
}
