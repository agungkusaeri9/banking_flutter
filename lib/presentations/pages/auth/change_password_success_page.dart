import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ibanking_flutter/core/themes/app_colors.dart';
import 'package:ibanking_flutter/core/themes/app_images.dart';
import 'package:ibanking_flutter/core/themes/app_text_styles.dart';
import 'package:ibanking_flutter/presentations/widgets/form/app_form_button.dart';
import 'package:ibanking_flutter/routes/app_routes.dart';

class ChangePasswordSuccessPage extends StatelessWidget {
  const ChangePasswordSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(""),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            context.go(AppRoutes.signIn);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            SvgPicture.asset(
              AppImages.changePasswordSuccessIcon,
              height: 216,
              width: 337,
            ),
            const SizedBox(height: 30),
            Text(
              "Change password successfully!",
              style:
                  AppTextStyles.title3.copyWith(color: AppColors.primaryDark),
            ),
            const SizedBox(height: 30),
            Text(
              "You have successfully change password. \nPlease use the new password when Sign in.",
              style: AppTextStyles.body3.copyWith(
                color: AppColors.neutral900,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            AppFormButton(text: "OK", onPressed: () {})
          ],
        ),
      ),
    );
  }
}
