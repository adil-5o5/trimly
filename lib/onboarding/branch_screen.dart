import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:trimly/admin/setup/many/many_setup.dart';
import 'package:trimly/admin/setup/one/one_setup.dart';
import 'package:trimly/widgets/custombutton.dart';

class BranchScreen extends StatefulWidget {
  const BranchScreen({super.key});

  @override
  State<BranchScreen> createState() => _BranchScreenState();
}

class _BranchScreenState extends State<BranchScreen> {
  bool _isChecking = true;

  @override
  void initState() {
    super.initState();
    _checkExistingChoice();
  }

  void _checkExistingChoice() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      try {
        final doc = await FirebaseFirestore.instance.collection('shops').doc(user.uid).get();
        if (doc.exists) {
          final bool isMany = doc.data()?['hasMultipleBranches'] ?? false;
          if (mounted) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => isMany ? const ManySetup() : const OneSetup(),
              ),
            );
          }
          return;
        }
      } catch (e) {
        debugPrint("Error checking existing choice: $e");
      }
    }
    if (mounted) setState(() => _isChecking = false);
  }

  @override
  Widget build(BuildContext context) {
    if (_isChecking) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: Color(0xff1f7a5a)),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const Spacer(flex: 2),

              // ---------------- Title ----------------
              const Text(
                "Do you have\nmultiple branches?",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 12),

              // ---------------- Helper Text ----------------
              const Text(
                "This helps us customize your dashboard experience",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey, height: 1.5),
              ),

              const SizedBox(height: 40),
              // ---------------- Buttons ----------------
              Column(
                children: [
                  CustomButton(
                    text: "YES, MULTIPLE BRANCHES",
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ManySetup()),
                      );
                    },
                  ),

                  const SizedBox(height: 16),

                  CustomButton(
                    text: "NO, ONLY ONE BRANCH",
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const OneSetup()),
                      );
                    },
                    isPrimary: false,
                    textColor: const Color(0xff1f7a5a),
                    showBorder: true,
                  ),
                ],
              ),

              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}
