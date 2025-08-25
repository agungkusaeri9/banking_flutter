import 'package:go_router/go_router.dart';
import 'package:ibanking_flutter/presentations/pages/auth/change_password_page.dart';
import 'package:ibanking_flutter/presentations/pages/auth/change_password_success_page.dart';
import 'package:ibanking_flutter/presentations/pages/auth/forgot_password_code_page.dart';
import 'package:ibanking_flutter/presentations/pages/auth/forgot_password_page.dart';
import 'package:ibanking_flutter/presentations/pages/auth/sign_in_page.dart';
import 'package:ibanking_flutter/presentations/pages/auth/sign_up_page.dart';
import 'package:ibanking_flutter/presentations/pages/home_page.dart';
import 'package:ibanking_flutter/presentations/pages/message_page.dart';
import 'package:ibanking_flutter/presentations/pages/search/branch_page.dart';
import 'package:ibanking_flutter/presentations/pages/search/exchange_rate_page.dart';
import 'package:ibanking_flutter/presentations/pages/search/interest_rate_page.dart';
import 'package:ibanking_flutter/presentations/pages/search/language_page.dart';
import 'package:ibanking_flutter/presentations/pages/search/search_page.dart';
import 'package:ibanking_flutter/presentations/pages/setting_page.dart';
import 'package:ibanking_flutter/presentations/pages/splash_page.dart';
import 'package:ibanking_flutter/presentations/widgets/custom_bottom_nav.dart';

class AppRoutes {
  static const splash = '/';
  static const signIn = '/sign-in';
  static const signUp = '/sign-up';
  static const home = '/home';
  static const forgotPassword = '/forgot-password';
  static const forgotPasswordCode = '/forgot-password-code';
  static const changePassword = '/change-password';
  static const changePasswordSuccess = '/change-password-success';

  static const messagePage = '/message';
  static const settingPage = '/setting';

  static const searchPage = '/search';
  static const branchPage = '/search/branch';
  static const interestRatePage = '/search/interestrate';
  static const exchangeRatePage = '/search/exchangerate';
  static const languagePage = '/search/language';

  static final router = GoRouter(
    initialLocation: languagePage,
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
      GoRoute(
        path: changePassword,
        builder: (context, state) => const ChangePasswordPage(),
      ),
      GoRoute(
        path: changePasswordSuccess,
        builder: (context, state) => const ChangePasswordSuccessPage(),
      ),
      GoRoute(
        path: branchPage,
        builder: (context, state) => const BranchPage(),
      ),
      GoRoute(
        path: interestRatePage,
        builder: (context, state) => const InterestRatePage(),
      ),
      GoRoute(
        path: exchangeRatePage,
        builder: (context, state) => const ExchangeRatePage(),
      ),
      GoRoute(
        path: languagePage,
        builder: (context, state) => const LanguagePage(),
      ),

      // ShellRoute untuk halaman yang pakai bottom nav
      ShellRoute(
        builder: (context, state, child) {
          return CustomBottomNav(child: child);
        },
        routes: [
          GoRoute(
            path: home,
            builder: (context, state) => const HomePage(),
          ),
          GoRoute(
            path: searchPage,
            builder: (context, state) => const SearchPage(),
          ),
          GoRoute(
            path: messagePage,
            builder: (context, state) => const MessagePage(),
          ),
          GoRoute(
            path: settingPage,
            builder: (context, state) => const SettingPage(),
          ),
        ],
      ),
    ],
  );
}
