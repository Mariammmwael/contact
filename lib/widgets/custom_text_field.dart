import 'package:contact/core/my_color.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String hint;
  final TextEditingController controller;
  final TextInputType keyboardType;

  const CustomTextField({
    super.key,
    required this.hint,
    required this.controller,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      cursorColor: MyColor.goldColor,
      style: const TextStyle(color: MyColor.goldColor),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: MyColor.goldColor),
        filled: true,
        fillColor: MyColor.primaryColor,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: MyColor.goldColor, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: MyColor.goldColor, width: 2),
        ),
      ),
    );
  }
}
