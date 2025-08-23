import 'package:flutter/material.dart';
import 'package:ibanking_flutter/core/themes/app_colors.dart';
import 'package:ibanking_flutter/core/themes/app_text_styles.dart';

class AppFormButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color bgColor;
  final Color textColor;
  final bool isDisabled;

  const AppFormButton(
      {super.key,
      required this.text,
      required this.onPressed,
      this.bgColor = AppColors.primaryDark,
      this.textColor = Colors.white,
      this.isDisabled = false});

  @override
  Widget build(BuildContext context) {
    final bool disabled = isDisabled || onPressed == () {};
    return SizedBox(
      width: double.infinity,
      height: 44,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          foregroundColor: textColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 3,
        ),
        onPressed: disabled ? null : onPressed,
        child: Text(
          text,
          style: AppTextStyles.body1.copyWith(color: textColor),
        ),
      ),
    );
  }
}
