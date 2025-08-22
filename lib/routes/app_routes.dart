import 'package:go_router/go_router.dart';
import 'package:ibanking_flutter/presentations/pages/auth/sign_in_page.dart';
import 'package:ibanking_flutter/presentations/pages/auth/sign_up_page.dart';
import 'package:ibanking_flutter/presentations/pages/home_page.dart';
import 'package:ibanking_flutter/presentations/pages/splash_page.dart';

class AppPages {
  static const splash = '/';
  static const signIn = '/sign-in';
  static const signUp = '/sign-up';
  static const home = '/home';

  static final router = GoRouter(
    initialLocation: splash,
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
        path: home,
        builder: (context, state) => const HomePage(),
      ),
    ],
  );
}
