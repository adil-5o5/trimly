import 'package:flutter/material.dart';
import 'package:trimly/onboarding/branch_screen.dart';
import 'package:trimly/onboarding/waiting_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 80),

              // ---------------- Title ----------------
              const Text(
                "Welcome to Trimly",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 8),

              // ---------------- Helper Text ----------------
              const Text(
                "Tell us who you are to continue",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),

              const SizedBox(height: 50),

              // ---------------- OWNER BUTTON ----------------
              _primaryButton(
                text: "I am an Owner",
                onTap: () {
                  // Navigate to owner flow
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => BranchScreen()),
                  );
                },
              ),

              const SizedBox(height: 16),

              // ---------------- STAFF BUTTON ----------------
              _secondaryButton(
                text: "I am a Staff",
                onTap: () {
                  // Navigate to waiting / staff flow
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => WaitingScreen()),
                  );
                },
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- PRIMARY (OWNER) BUTTON ----------------
  Widget _primaryButton({required String text, required VoidCallback onTap}) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xff1f7a5a),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  // ---------------- SECONDARY (STAFF) BUTTON ----------------
  Widget _secondaryButton({required String text, required VoidCallback onTap}) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Color(0xff1f7a5a), width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          backgroundColor: const Color(0xffeef7f3),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xff1f7a5a),
          ),
        ),
      ),
    );
  }
}
