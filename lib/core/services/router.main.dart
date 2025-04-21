part of 'router.dart';

Route<dynamic> generateRoute(RouteSettings settings) {
  switch (settings.name) {
    // OnBoarding Screen -> '/'
    case OnBoardingScreen.routeName:
      final prefs = sl<SharedPreferences>();
      return _pageBuilder((context) {
        if (prefs.getBool(kFirstTimerKey) ?? true) {
          return BlocProvider(
            create: (_) => sl<OnBoardingCubit>(),
            child: const OnBoardingScreen(),
          );
        } else if (prefs.getBool(kLoged) ?? false) {
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => sl<AuthCubit>(),
              ),
              BlocProvider(
                create: (context) => sl<WebSocketCubit>(),
              ),
            ],
            child: Dashboard(),
          );
        } else {
          return BlocProvider(
            create: (context) => sl<AuthCubit>(),
            child: const LoginScreen(),
          );
        }
      }, settings: settings);

    // login screen -> '/login'
    case LoginScreen.routeName:
      return _pageBuilder(
        (_) => BlocProvider(
          create: (context) => sl<AuthCubit>(),
          child: const LoginScreen(),
        ),
        settings: settings,
      );

    // sign up screen -> '/signup'
    case SignUpScreen.routeName:
      return _pageBuilder(
        (_) => BlocProvider(
          create: (context) => sl<AuthCubit>(),
          child: const SignUpScreen(),
        ),
        settings: settings,
      );

    // verify otp screen -> '/verify-otp'
    case VerifyOtpScreen.routeName:
      final args = settings.arguments as Map<String, dynamic>?;
      final email = args?['email'] ?? '';
      return _pageBuilder(
        (_) => BlocProvider(
          create: (context) => sl<AuthCubit>(),
          child: VerifyOtpScreen(email: email.toString()),
        ),
        settings: settings,
      );

    // forgot password email screen -> '/forgot-password-email'
    case ForgotPasswordEmailScreen.routeName:
      return _pageBuilder(
        (_) => const ForgotPasswordEmailScreen(),
        settings: settings,
      );

    // Dashboard screen -> '/dashboard'
    case Dashboard.routeName:
      return _pageBuilder(
        (_) => MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => sl<AuthCubit>(),
            ),
            BlocProvider(
              create: (context) => sl<WebSocketCubit>(),
            ),
          ],
          child: Dashboard(),
        ),
        settings: settings,
      );




    default:
      return _pageBuilder((_) => const Placeholder(), settings: settings);
  }
}

PageRouteBuilder<dynamic> _pageBuilder(
  Widget Function(BuildContext) page, {
  required RouteSettings settings,
}) {
  return PageRouteBuilder(
    settings: settings,
    transitionsBuilder:
        (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
    pageBuilder: (context, _, __) => page(context),
  );
}
