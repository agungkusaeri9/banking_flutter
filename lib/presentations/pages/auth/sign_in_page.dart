import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibanking_flutter/core/themes/app_colors.dart';
import 'package:ibanking_flutter/core/themes/app_images.dart';
import 'package:ibanking_flutter/core/themes/app_text_styles.dart';
import 'package:ibanking_flutter/presentations/widgets/form/app_form_button.dart';
import 'package:ibanking_flutter/presentations/widgets/form/app_form_input.dart';
import 'package:ibanking_flutter/routes/app_routes.dart';
import 'package:go_router/go_router.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background biru full
          Container(
            color: AppColors.primaryDark,
            height: double.infinity,
            width: double.infinity,
          ),

          Positioned(
            top: 100,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
                decoration: const BoxDecoration(
                  color: AppColors.neutral0,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 36, vertical: 26),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                "Welcome Back",
                                style: AppTextStyles.title1.copyWith(
                                  color: AppColors.primaryDark,
                                ),
                              ),
                              Text(
                                "Hello there, sign in to continue",
                                style: AppTextStyles.caption2
                                    .copyWith(color: AppColors.neutral900),
                              ),
                              const SizedBox(height: 35),
                              Center(
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      height: 150,
                                      width: 150,
                                      decoration: const BoxDecoration(
                                        color: AppColors.primaryExtraLight,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Center(
                                        child: Image.asset(
                                          AppImages.keyLogin,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 35),
                              AppFormInput(
                                  placeholder: "Email",
                                  controller: TextEditingController()),
                              const SizedBox(height: 20),
                              AppFormInput(
                                  placeholder: "Password",
                                  controller: TextEditingController(),
                                  obscureText: true),
                              const SizedBox(height: 10),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      context.push(AppRoutes.forgotPassword);
                                    },
                                    child: Text(
                                      "Forgot Password?",
                                      style: AppTextStyles.caption1.copyWith(
                                        color: AppColors.neutral400,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 30),
                              AppFormButton(
                                  text: "Sign In",
                                  onPressed: () {
                                    context.push(AppRoutes.home);
                                  }),
                              const SizedBox(height: 20),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    AppImages.fingerPrint,
                                    height: 64,
                                    width: 64,
                                  )
                                ],
                              ),
                              const SizedBox(height: 20),
                              Column(children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Don't have an account? ",
                                      style: GoogleFonts.poppins(
                                        color: AppColors.neutral900,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12,
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        context.push(AppRoutes.signUp);
                                        // context.go(AppRoutes.signUp);
                                      },
                                      child: Text(
                                        "Sign Up",
                                        style: GoogleFonts.poppins(
                                          color: AppColors.primaryDark,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 12,
                                        ),
                                      ),
                                    )
                                  ],
                                )
                              ])
                            ])
                      ],
                    ),
                  ),
                )),
          ),

          // Header di atas
          Positioned(
            top: 50,
            left: 16,
            right: 16,
            child: Row(
              children: [
                IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.arrow_back, color: Colors.white)),
                const SizedBox(width: 12),
                const Text(
                  "Sign in",
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
