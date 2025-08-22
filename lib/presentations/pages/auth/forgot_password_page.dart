import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ibanking_flutter/core/themes/app_colors.dart';
import 'package:ibanking_flutter/core/themes/app_text_styles.dart';
import 'package:ibanking_flutter/presentations/pages/widgets/form/app_form_button.dart';
import 'package:ibanking_flutter/presentations/pages/widgets/form/app_input.dart';
import 'package:ibanking_flutter/routes/app_routes.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            context.push(AppRoutes.signIn);
          },
        ),
        title: Text("Forgot Password", style: AppTextStyles.title2),
      ),
      body: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Container(
              height: 250,
              width: double.infinity,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(20)),
                color: AppColors.neutral0,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.neutral200, // warna shadow
                    blurRadius: 6.0, // makin besar makin blur
                    spreadRadius: 2.0, // seberapa melebar
                    offset: Offset(2.0, 2.0), // arah shadow (x,y)
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Type your phone number",
                      style: AppTextStyles.caption1,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    AppFormInput(
                        placeholder: "(+62)",
                        controller: TextEditingController()),
                    const SizedBox(
                      height: 20,
                    ),
                    Text(
                      "We texted you a code to verify your phone number",
                      style: AppTextStyles.body3,
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    AppFormButton(
                        text: "Send",
                        onPressed: () {
                          context.push(AppRoutes.forgotPasswordCode);
                        })
                  ],
                ),
              ))),
    );
  }
}
