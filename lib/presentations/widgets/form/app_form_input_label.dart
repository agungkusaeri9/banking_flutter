import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibanking_flutter/core/themes/app_colors.dart';
import 'package:ibanking_flutter/core/themes/app_text_styles.dart';

class AppFormInputLabel extends StatelessWidget {
  final String? label;
  final TextEditingController controller;
  final bool obscureText;
  final String? placeholder;
  final TextInputType? keyboardType;

  const AppFormInputLabel({
    super.key,
    this.label,
    required this.controller,
    this.obscureText = false,
    this.placeholder,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label ?? '', style: AppTextStyles.caption1),
          const SizedBox(
            height: 6,
          ),
          TextFormField(
            controller: controller,
            obscureText: obscureText,
            textAlign: TextAlign.start,
            keyboardType: keyboardType,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
            decoration: InputDecoration(
              hintText: placeholder,
              hintStyle: const TextStyle(
                color: Color(0xFFCBCBCB),
              ),
              labelStyle: const TextStyle(
                color: Color(0xFFCBCBCB),
              ),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 12, // ini yang ngatur vertikal alignment
                horizontal: 16,
              ),
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(20)),
              ),
              enabledBorder: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(20)),
                borderSide: BorderSide(color: Color(0xFFCBCBCB), width: 1),
              ),
              focusedBorder: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(20)),
                borderSide: BorderSide(color: Color(0xFFCBCBCB), width: 1),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
