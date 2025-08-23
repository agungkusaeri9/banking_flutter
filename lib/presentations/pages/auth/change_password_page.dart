import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ibanking_flutter/core/themes/app_colors.dart';
import 'package:ibanking_flutter/core/themes/app_text_styles.dart';
import 'package:ibanking_flutter/presentations/widgets/form/app_form_button.dart';
import 'package:ibanking_flutter/presentations/widgets/form/app_form_input.dart';
import 'package:ibanking_flutter/presentations/widgets/form/app_form_input_label.dart';
import 'package:ibanking_flutter/routes/app_routes.dart';

class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({super.key});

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
        title: Text("Change Password", style: AppTextStyles.title2),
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
                    AppFormInputLabel(
                      controller: TextEditingController(),
                      label: "Password",
                      placeholder: "Password",
                      obscureText: true,
                    ),
                    AppFormInputLabel(
                      controller: TextEditingController(),
                      label: "Confirm Password",
                      placeholder: "Confirm Password",
                      obscureText: true,
                    ),
                    const SizedBox(
                      height: 40,
                    ),
                    AppFormButton(
                        text: "Change password",
                        onPressed: () {
                          print("Change Password Submitted");
                        })
                  ],
                ),
              ))),
    );
  }
}
