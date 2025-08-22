import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibanking_flutter/core/themes/app_colors.dart';
import 'package:ibanking_flutter/core/themes/app_images.dart';
import 'package:ibanking_flutter/core/themes/app_text_styles.dart';
import 'package:ibanking_flutter/presentations/pages/widgets/form/app_form_button.dart';
import 'package:ibanking_flutter/presentations/pages/widgets/form/app_input.dart';
import 'package:ibanking_flutter/routes/app_routes.dart';
import 'package:go_router/go_router.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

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
                                "Welcome to us,",
                                style: AppTextStyles.title1.copyWith(
                                  color: AppColors.primaryDark,
                                ),
                              ),
                              Text(
                                "Hello there, create New account",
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
                                          "assets/icons/auth_image_default.png",
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 35),
                              AppFormInput(
                                  label: "Name",
                                  controller: TextEditingController()),
                              const SizedBox(height: 20),
                              AppFormInput(
                                  label: "Email",
                                  controller: TextEditingController()),
                              const SizedBox(height: 20),
                              AppFormInput(
                                  label: "Password",
                                  controller: TextEditingController(),
                                  obscureText: true),
                              const SizedBox(height: 10),
                              SizedBox(
                                height: 40,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Checkbox(
                                      value: false,
                                      activeColor: AppColors.primaryDark,
                                      checkColor: AppColors.neutral0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      onChanged: (bool? value) {},
                                      materialTapTargetSize: MaterialTapTargetSize
                                          .shrinkWrap, // hilangkan padding default
                                      visualDensity: VisualDensity
                                          .compact, // kecilin tap target biar sejajar
                                    ),
                                    Expanded(
                                      child: Text(
                                          "By creating an account you agree to our Terms and Conditions",
                                          softWrap: true,
                                          style: GoogleFonts.lato(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400)),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 30),
                              AppFormButton(text: "Sign Up", onPressed: () {}),
                              const SizedBox(height: 20),
                              Column(children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Have an account? ",
                                      style: GoogleFonts.poppins(
                                        color: AppColors.neutral900,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12,
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        context.go(AppRoutes.signIn);
                                      },
                                      child: Text(
                                        "Sign In",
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
                  "Sign up",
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
