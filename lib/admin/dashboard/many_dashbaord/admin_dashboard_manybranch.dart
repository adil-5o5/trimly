import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:trimly/admin/dashboard/many_dashbaord/admindashbaord_card.dart';
import 'package:trimly/admin/dashboard/one_dashbaord/admin_dashbaord_onebranch.dart';
import 'package:trimly/navigation/admin/admin_appbar.dart';
import 'package:trimly/navigation/admin/admin_drawer.dart';

class AdminDashboardManyBranch extends StatefulWidget {
  const AdminDashboardManyBranch({super.key});

  @override
  State<AdminDashboardManyBranch> createState() => _AdminDashboardManyBranchState();
}

class _AdminDashboardManyBranchState extends State<AdminDashboardManyBranch> {
  String _shopName = "Loading...";
  String _city = "";
  List<Map<String, dynamic>> _branches = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      try {
        final shopDoc = await FirebaseFirestore.instance.collection('shops').doc(user.uid).get();
        if (shopDoc.exists) {
          _shopName = shopDoc.data()?['shopName'] ?? "Trimly Salon";
          _city = shopDoc.data()?['city'] ?? "Chennai";
        }

        final branchesSnapshot = await FirebaseFirestore.instance
            .collection('shops')
            .doc(user.uid)
            .collection('branches')
            .get();

        if (mounted) {
          setState(() {
            _branches = branchesSnapshot.docs.map((doc) => doc.data()).toList();
            _isLoading = false;
          });
        }
      } catch (e) {
        debugPrint("Error fetching many branch data: $e");
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),

      // -------- AppBar --------
      appBar: AdminAppBar(shopName: _shopName),

      // -------- Drawer --------
      endDrawer: AdminDrawer(shopName: _shopName, city: _city, isManyBranch: true),

      // -------- Body --------
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Color(0xff1f7a5a)))
          : SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  int crossAxisCount = 2;

                  if (constraints.maxWidth >= 900) {
                    crossAxisCount = 4;
                  } else if (constraints.maxWidth >= 600) {
                    crossAxisCount = 3;
                  }

                  return SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // -------- Page Title --------
                        const Text(
                          "Branches Overview",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          "${_branches.length} branches • Today",
                          style: const TextStyle(fontSize: 14, color: Colors.grey),
                        ),

                        const SizedBox(height: 20),

                        // -------- Branch Grid --------
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: _branches.length,
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: crossAxisCount,
                            crossAxisSpacing: 14,
                            mainAxisSpacing: 14,
                            childAspectRatio: 1.15,
                          ),
                          itemBuilder: (context, index) {
                            final branch = _branches[index];

                            return ManyDashboardCard(
                              branchName: branch["branchName"] ?? "Branch",
                              todayRevenue: 0.0, // Replace with real revenue if available
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => AdminDashboardOneBranch(
                                      isViewingFromMany: true,
                                      branchData: branch,
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
    );
  }
}

