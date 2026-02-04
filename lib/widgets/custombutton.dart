import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  // REQUIRED
  final String text;
  final VoidCallback onPressed;

  // OPTIONAL / CONFIG
  final bool isPrimary; // true = dark green, false = light green
  final bool showBorder;
  final IconData? icon;
  final Color textColor;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isPrimary = true,
    this.showBorder = false,
    this.icon,
    this.textColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    final Color darkGreen = const Color(0xff1f7a5a);
    final Color lightGreen = const Color(0xffB0D6C8);

    final Color backgroundColor = isPrimary ? darkGreen : lightGreen;

    return SizedBox(
      width: double.infinity, // ✅ full width
      height: 56,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: showBorder
                ? const BorderSide(color: Color(0xff1f7a5a), width: 1.5)
                : BorderSide.none,
          ),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, color: textColor, size: 20),
              const SizedBox(width: 8),
            ],
            Text(
              text,
              style: TextStyle(
                color: textColor,
                fontSize: 16,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
