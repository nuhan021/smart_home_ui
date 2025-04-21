import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconly/iconly.dart';
import 'package:smart_home/core/common/widgets/custom_loading_indicator.dart';
import 'package:smart_home/core/common/widgets/rounded_rectangular_button.dart';
import 'package:smart_home/core/resources/colors.dart';
import 'package:smart_home/core/utils/core_utils.dart';
import 'package:smart_home/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:smart_home/features/auth/presentation/widgets/i_form_field.dart';
import 'package:smart_home/features/dashboard/presentation/views/dashboard.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({
    required this.emailController,
    required this.passwordController,
    required this.formKey,
    super.key,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;
  final GlobalKey<FormState> formKey;

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  bool obscurePassword = true;
  static const gapH25 = SizedBox(height: 20,);
  static const gapH40 = SizedBox(height: 40,);

  void _login() {
    FocusManager.instance.primaryFocus?.unfocus();
    context.read<AuthCubit>().login(
      email: widget.emailController.text.trim(),
      password: widget.passwordController.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // email text input
          IFormField(
            controller: widget.emailController,
            label: 'Email',
            hintText: 'example@email.com',
            textInputType: TextInputType.emailAddress,
            prefixIcon: const Icon(IconlyLight.user),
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

          gapH40,

          // login button
          BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state is Error) {
                CoreUtils.showSnackBar(
                  context: context,
                  message: state.message,
                  statusCode: state.statusCode,
                  backgroundColor: Colors.red,
                );
              } else if (state is LoggedIn) {
                CoreUtils.showSnackBar(
                  context: context,
                  message: 'Login successfully',
                  statusCode: 206,
                  backgroundColor: Colours.accentColor,
                );

                Navigator.pushReplacementNamed(
                  context,
                  Dashboard.routeName,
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
                onPressed: _login,
              );
            },
          ),
        ],
      ),
    );
  }
}
