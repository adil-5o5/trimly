import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trimly/admin/dashboard/one_dashbaord/admin_dashbaord_onebranch.dart';
import 'package:trimly/widgets/custombutton.dart';

import 'package:share_plus/share_plus.dart';

class OneCode extends StatefulWidget {
  const OneCode({super.key});

  @override
  State<OneCode> createState() => _OneCodeState();
}

class _OneCodeState extends State<OneCode> {
  String? _branchCode;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchBranchCode();
  }

  void _fetchBranchCode() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      try {
        final doc = await FirebaseFirestore.instance.collection('shops').doc(user.uid).get();
        if (doc.exists) {
          setState(() {
            _branchCode = doc.data()?['shopCode'];
            _isLoading = false;
          });
        }
      } catch (e) {
        debugPrint("Error fetching branch code: $e");
        setState(() => _isLoading = false);
      }
    }
  }

  void _shareCode() {
    if (_branchCode != null) {
      Share.share(
        'Join my salon branch on Trimly! Use this invite code: $_branchCode',
        subject: 'Trimly Branch Invite Code',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false, // Disable back button
      child: Scaffold(
        backgroundColor: const Color(0xfff7f7f7),
        body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: _isLoading
              ? const Center(child: CircularProgressIndicator(color: Color(0xff1f7a5a)))
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 40),

                    // ---------------- Title ----------------
                    const Text(
                      "Branch Code",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),

                    const SizedBox(height: 10),

                    // ---------------- Helper Text ----------------
                    const Text(
                      "Share this code with your staff so they can join your branch",
                      style: TextStyle(fontSize: 16, color: Colors.grey, height: 1.4),
                    ),

                    const SizedBox(height: 30),

                    // ---------------- Code Card ----------------
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 14,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "INVITE CODE",
                            style: TextStyle(
                              fontSize: 13,
                              letterSpacing: 1.2,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey,
                            ),
                          ),

                          const SizedBox(height: 14),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                _branchCode ?? "------",
                                style: const TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 3,
                                  color: Color(0xff1f7a5a),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.copy,
                                  color: Color(0xff1f7a5a),
                                ),
                                onPressed: () {
                                  if (_branchCode != null) {
                                    Clipboard.setData(ClipboardData(text: _branchCode!));
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text("Code copied to clipboard"),
                                      ),
                                    );
                                  }
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
                    // ---------------- Share Button ----------------
                    CustomButton(
                      text: "SHARE CODE",
                      isPrimary: false,
                      showBorder: true,
                      textColor: const Color(0xff1f7a5a),
                      icon: Icons.share,
                      onPressed: _shareCode,
                    ),

                    const Spacer(),

                    // ---------------- next Button ----------------
                    CustomButton(
                      text: "NEXT",
                      isPrimary: true,
                      showBorder: false,
                      textColor: Colors.white,
                      icon: Icons.arrow_forward,
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AdminDashboardOneBranch(),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
          ),
        ),
      ),
    );
  }
}

