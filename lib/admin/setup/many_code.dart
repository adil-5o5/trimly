import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:trimly/admin/dashboard/many_dashbaord/admin_dashboard_manybranch.dart';
import 'package:trimly/widgets/custombutton.dart';

class ManyCode extends StatefulWidget {
  const ManyCode({super.key});

  @override
  State<ManyCode> createState() => _ManyCodeState();
}

class _ManyCodeState extends State<ManyCode> {
  List<Map<String, dynamic>> _branches = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchBranchCodes();
  }

  void _fetchBranchCodes() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      try {
        final branchesSnapshot = await FirebaseFirestore.instance
            .collection('shops')
            .doc(user.uid)
            .collection('branches')
            .orderBy('createdAt', descending: false)
            .get(const GetOptions(source: Source.server));

        setState(() {
          _branches = branchesSnapshot.docs.map((doc) => doc.data()).toList();
          _isLoading = false;
        });
      } catch (e) {
        debugPrint("Error fetching branch codes: $e");
        setState(() => _isLoading = false);
      }
    }
  }

  void _shareCode(String branchName, String code) {
    Share.share(
      'Join the $branchName branch on Trimly! Use this invite code: $code',
      subject: 'Trimly Branch Invite Code',
    );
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
                        "Branch Codes",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // ---------------- Helper Text ----------------
                      const Text(
                        "Share the respective branch code with your staff",
                        style: TextStyle(fontSize: 16, color: Colors.grey, height: 1.4),
                      ),

                      const SizedBox(height: 30),

                      // ---------------- Branch Code List ----------------
                      Expanded(
                        child: ListView.separated(
                          itemCount: _branches.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 16),
                          itemBuilder: (context, index) {
                            final branch = _branches[index];
                            return _branchCodeCard(
                              context,
                              branchName: branch["branchName"] ?? "Branch",
                              location: branch["city"] ?? "",
                              code: branch["branchCode"] ?? "------",
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 20),

                      // ---------------- Continue Button ----------------
                      CustomButton(
                        text: "CONTINUE",
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const AdminDashboardManyBranch(),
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

  // ---------------- BRANCH CODE CARD ----------------
  Widget _branchCodeCard(
    BuildContext context, {
    required String branchName,
    required String location,
    required String code,
  }) {
    return Container(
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
          // ---------------- Branch Name ----------------
          Text(
            branchName,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: Color(0xff1f7a5a),
            ),
          ),

          const SizedBox(height: 4),

          // ---------------- Location ----------------
          Text(
            location,
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          ),

          const SizedBox(height: 18),

          const Text(
            "INVITE CODE",
            style: TextStyle(
              fontSize: 13,
              letterSpacing: 1.2,
              fontWeight: FontWeight.w600,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                code,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                  color: Color(0xff1f7a5a),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.copy, color: Color(0xff1f7a5a)),
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: code));
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("$branchName code copied")),
                  );
                },
              ),
            ],
          ),

          const SizedBox(height: 16),

          // ---------------- Share Button ----------------
          CustomButton(
            text: "SHARE CODE",
            isPrimary: false,
            showBorder: true,
            textColor: const Color(0xff1f7a5a),
            icon: Icons.share,
            onPressed: () => _shareCode(branchName, code),
          ),
        ],
      ),
    );
  }
}

