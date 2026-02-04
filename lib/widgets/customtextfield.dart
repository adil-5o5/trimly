import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextfield extends StatelessWidget {
  final String hintText;
  final IconData? prefixIcon;
  final String? prefixText;
  final TextInputType keyboardType;
  final int? maxLength;
  final int? minLength;
  final List<TextInputFormatter>? inputFormatters;
  final TextEditingController controller;
  final FocusNode focusNode;
  final void Function(String value)? onChanged;

  const CustomTextfield({
    super.key,
    required this.hintText,
    this.prefixIcon,
    this.prefixText,
    this.keyboardType = TextInputType.text,
    this.maxLength,
    this.minLength,
    this.inputFormatters,
    this.onChanged,
    required this.controller,
    required this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity, // ✅ full width
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        onChanged: onChanged,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        style: const TextStyle(
          fontSize: 20, // ✅ suitable readable size
          fontWeight: FontWeight.w500,
          color: Colors.black,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(fontSize: 16, color: Colors.grey.shade400),

          // Prefix Icon
          prefixIcon: prefixIcon != null
              ? Icon(prefixIcon, color: Colors.grey.shade600)
              : null,

          prefixText: prefixText,
          prefixStyle: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),

          filled: true,
          fillColor: Colors.white, // ✅ pure white bg

          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),

          // Unfocused border
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: Colors.grey.shade300, // ✅ light border
            ),
          ),

          // Focused border
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: Color(0xff1f7a5a), // ✅ brand green
              width: 2,
            ),
          ),

          counterText: "", // hide counter
        ),
        maxLength: maxLength,
      ),
    );
  }
}
