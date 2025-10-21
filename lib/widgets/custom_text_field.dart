import 'package:flutter/material.dart';

class CustomFormTextField extends StatelessWidget {
  CustomFormTextField(
      {super.key,
      this.hintText,
      this.prefixIcon,
      this.obsecureText = false,
      this.onChanged,
      this.controller,
    this.textInputType});
  final String? hintText;
  final Icon? prefixIcon;
  final bool obsecureText;
  final Function(String)? onChanged;
  final TextEditingController? controller;
  final TextInputType? textInputType;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: textInputType,
      controller: controller,
      onChanged: onChanged,
      obscureText: obsecureText,
      style: const TextStyle(
        color: Colors.black,
      ),
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        hintText: hintText,
        prefixIcon: prefixIcon,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
