import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smart_home/core/resources/colors.dart';
import 'package:smart_home/features/auth/presentation/views/login_screen.dart';
import 'package:smart_home/features/auth/presentation/widgets/sign_up_form.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  static const routeName = '/signup';

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController retypePasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  static const gapH40 = SizedBox(height: 40);
  static const gapH10 = SizedBox(height: 10);
  static const padding16 = EdgeInsets.all(16);

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    retypePasswordController.dispose();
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
                    'Register',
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
                    'Explore the new technologies and training with ease.',
                    overflow: TextOverflow.visible,
                    style: GoogleFonts.robotoSlab(
                      fontSize: 12,
                      color: Colours.textGrey,
                    ),
                  ),
                ),

                gapH40,

                // sign up form
                SignUpForm(
                  emailController: emailController,
                  passwordController: passwordController,
                  retypePasswordController: retypePasswordController,
                  formKey: formKey,
                  nameController: nameController,
                ),

                const SizedBox(height: 50),

                Text(
                  'Already have an account ?',
                  style: GoogleFonts.robotoSlab(
                    fontSize: 14,
                    color: Colours.textGrey,
                  ),
                ),

                TextButton(
                  onPressed:
                      () => Navigator.pushReplacementNamed(
                        context,
                        LoginScreen.routeName,
                      ),
                  child: Text(
                    'Login',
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
