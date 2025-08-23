import 'package:flutter/material.dart';

class AppFormInput extends StatelessWidget {
  final String? label;
  final TextEditingController controller;
  final bool obscureText;
  final String? placeholder;
  final TextInputType? keyboardType;

  const AppFormInput({
    super.key,
    this.label,
    required this.controller,
    this.obscureText = false,
    this.placeholder,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: TextFormField(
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
          labelText: label,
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
    );
  }
}
