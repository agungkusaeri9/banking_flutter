import 'package:go_router/go_router.dart';
import 'package:ibanking_flutter/presentations/pages/auth/forgot_password_code_page.dart';
import 'package:ibanking_flutter/presentations/pages/auth/forgot_password_page.dart';
import 'package:ibanking_flutter/presentations/pages/auth/sign_in_page.dart';
import 'package:ibanking_flutter/presentations/pages/auth/sign_up_page.dart';
import 'package:ibanking_flutter/presentations/pages/home_page.dart';
import 'package:ibanking_flutter/presentations/pages/splash_page.dart';

class AppRoutes {
  static const splash = '/';
  static const signIn = '/sign-in';
  static const signUp = '/sign-up';
  static const home = '/home';
  static const forgotPassword = '/forgot-password';
  static const forgotPasswordCode = '/forgot-password-code';

  static final router = GoRouter(
    initialLocation: signIn,
    routes: [
      GoRoute(
        path: splash,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: signIn,
        builder: (context, state) => const SignInPage(),
      ),
      GoRoute(
        path: signUp,
        builder: (context, state) => const SignUpPage(),
      ),
      GoRoute(
        path: forgotPassword,
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      GoRoute(
        path: forgotPasswordCode,
        builder: (context, state) => const ForgotPasswordCodePage(),
      ),
    ],
  );
}
