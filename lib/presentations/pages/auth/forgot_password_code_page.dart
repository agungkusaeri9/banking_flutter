import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ibanking_flutter/core/themes/app_colors.dart';
import 'package:ibanking_flutter/core/themes/app_text_styles.dart';
import 'package:ibanking_flutter/presentations/pages/widgets/form/app_form_button.dart';
import 'package:ibanking_flutter/presentations/pages/widgets/form/app_input.dart';
import 'package:ibanking_flutter/routes/app_routes.dart';

class ForgotPasswordCodePage extends StatelessWidget {
  const ForgotPasswordCodePage({super.key});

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
            context.go(AppRoutes.forgotPassword);
          },
        ),
        title: Text("Enter Code", style: AppTextStyles.title2),
      ),
      body: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Container(
              height: 300,
              // width: double.infinity,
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
                    Row(
                      children: [
                        Expanded(
                          child: AppFormInput(
                            placeholder: "Code",
                            controller: TextEditingController(),
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        const SizedBox(width: 10),
                        SizedBox(
                          width: 120, // fix width
                          child: AppFormButton(
                            text: "Resend",
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Text(
                      "We texted you a code to verify your phone number (+84) 0398829xxx",
                      style: AppTextStyles.body3.copyWith(
                        color: AppColors.neutral600,
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Text(
                      "This code will expired 10 minutes after this message. If you don't get a message.",
                      style: AppTextStyles.body3.copyWith(
                        color: AppColors.neutral600,
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    AppFormButton(
                        text: "Change password",
                        onPressed: () {
                          context.push(AppRoutes.forgotPasswordCode);
                        })
                  ],
                ),
              ))),
    );
  }
}
