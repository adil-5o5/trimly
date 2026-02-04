import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trimly/admin/dashboard/many_dashbaord/admin_dashboard_manybranch.dart';
import 'package:trimly/widgets/custombutton.dart';

class ManyCodeDrawer extends StatelessWidget {
  const ManyCodeDrawer({super.key});

  // Temporary random code generator (UI-only)
  String _generateCode() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final rand = Random();
    return List.generate(6, (_) => chars[rand.nextInt(chars.length)]).join();
  }

  @override
  Widget build(BuildContext context) {
    // Mock branch data (replace with backend data later)
    final List<Map<String, String>> branches = [
      {
        "branchName": "Perambur Branch",
        "location": "Perambur, Chennai",
        "code": _generateCode(),
      },
      {
        "branchName": "Anna Nagar Branch",
        "location": "Anna Nagar, Chennai",
        "code": _generateCode(),
      },
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Branch Codes",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w700),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => AdminDashboardManyBranch()),
          ),
        ),
      ),
      backgroundColor: const Color(0xfff7f7f7),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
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
                  itemCount: branches.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final branch = branches[index];
                    return _branchCodeCard(
                      context,
                      branchName: branch["branchName"]!,
                      location: branch["location"]!,
                      code: branch["code"]!,
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),
            ],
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
            onPressed: () {
              // TODO: Share logic
            },
          ),
        ],
      ),
    );
  }
}
