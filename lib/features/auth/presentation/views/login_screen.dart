import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smart_home/core/resources/colors.dart';
import 'package:smart_home/features/auth/presentation/views/forgot_password_email_screen.dart';
import 'package:smart_home/features/auth/presentation/views/sign_up_screen.dart';
import 'package:smart_home/features/auth/presentation/widgets/login_form.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  static const routeName = '/login';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  static const gapH40 = SizedBox(height: 40);
  static const gapH10 = SizedBox(height: 10);
  static const padding16 = EdgeInsets.all(16);

  void pushToSignup() => Navigator.pushReplacementNamed(context, SignUpScreen.routeName);
  void pushToForgotPasswordEmail() =>
      Navigator.pushNamed(context, ForgotPasswordEmailScreen.routeName);

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: padding16,
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Login',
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
                    'Please fill in the credentials',
                    style: GoogleFonts.robotoSlab(
                      fontSize: 12,
                      color: Colours.textGrey,
                    ),
                  ),
                ),

                gapH40,

                LoginForm(
                  emailController: emailController,
                  passwordController: passwordController,
                  formKey: formKey,
                ),

                const SizedBox(height: 30),

                TextButton(
                  onPressed: pushToForgotPasswordEmail,
                  child: Text(
                    'Forgot Password',
                    style: GoogleFonts.robotoSlab(
                      fontSize: 12,
                      color: Colours.textGrey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 50),

                Text(
                  "Don't have an account ?",
                  style: GoogleFonts.robotoSlab(
                    fontSize: 14,
                    color: Colours.textGrey,
                  ),
                ),

                TextButton(
                  onPressed: pushToSignup,
                  child: Text(
                    'Register',
                    style: GoogleFonts.robotoSlab(
                      fontSize: 14,
                      color: Colours.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
