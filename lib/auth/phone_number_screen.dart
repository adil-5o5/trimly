import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trimly/auth/otp_screen.dart';
import 'package:trimly/services/auth_service.dart';
import 'package:trimly/services/number_formatter.dart';
import 'package:trimly/widgets/custombutton.dart';
import 'package:trimly/widgets/customtextfield.dart';

class PhoneNumberScreen extends StatefulWidget {
  const PhoneNumberScreen({super.key});

  @override
  State<PhoneNumberScreen> createState() => _PhoneNumberScreenState();
}

class _PhoneNumberScreenState extends State<PhoneNumberScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final FocusNode _phoneFocusNode = FocusNode();
  final AuthService _authService = AuthService();
  bool _isLoading = false;

  void _sendOtp() async {
    String phone = _phoneController.text.replaceAll(' ', '');
    if (phone.length < 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a valid 10-digit number")),
      );
      return;
    }

    setState(() => _isLoading = true);

    // Using +91 as default. In a real app, you might want a country picker.
    String fullPhone = "+91$phone";

    await _authService.sendOtp(
      phoneNumber: fullPhone,
      onCodeSent: (verificationId) {
        setState(() => _isLoading = false);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => OtpScreen(phoneNumber: fullPhone),
          ),
        );
      },
      onError: (e) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message ?? "Failed to send OTP")),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            20,
            40,
            20,
            MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---------------- TITLE ----------------
              const Text(
                "Enter Phone Number",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 10),

              // ---------------- HELPER TEXT ----------------
              const Text(
                "We’ll send you a verification code to this number",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),

              const SizedBox(height: 30),

              // ---------------- PHONE INPUT ----------------
              CustomTextfield(
                hintText: "Phone number",
                prefixText: "+91 ",
                prefixIcon: Icons.phone,
                keyboardType: TextInputType.number, // ✅ number keyboard
                maxLength: 11, // 10 digits + space
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  PhoneNumberFormatter(),
                ],
                onChanged: (String value) {},
                controller: _phoneController,
                focusNode: _phoneFocusNode,
              ),

              const SizedBox(height: 40),

              // ---------------- CONTINUE BUTTON ----------------
              _isLoading
                  ? const Center(child: CircularProgressIndicator(color: Color(0xff1f7a5a)))
                  : CustomButton(
                      text: "CONTINUE",
                      onPressed: _sendOtp,
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
