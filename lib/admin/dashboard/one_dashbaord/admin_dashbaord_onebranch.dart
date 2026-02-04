import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:trimly/admin/dashboard/one_dashbaord/month_onebranch.dart';
import 'package:trimly/admin/dashboard/one_dashbaord/today_onebranch.dart';
import 'package:trimly/admin/dashboard/one_dashbaord/trendindicator_onebranch.dart';
import 'package:trimly/admin/dashboard/one_dashbaord/week_onebranch.dart';
import 'package:trimly/navigation/admin/admin_appbar.dart';
import 'package:trimly/navigation/admin/admin_drawer.dart';

class AdminDashboardOneBranch extends StatefulWidget {
  final bool isViewingFromMany;
  final Map<String, dynamic>? branchData;

  const AdminDashboardOneBranch({
    super.key,
    this.isViewingFromMany = false,
    this.branchData,
  });

  @override
  State<AdminDashboardOneBranch> createState() => _AdminDashboardOneBranchState();
}

class _AdminDashboardOneBranchState extends State<AdminDashboardOneBranch> {
  String _shopName = "Loading...";
  String _city = "";
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    if (widget.isViewingFromMany && widget.branchData != null) {
      _shopName = widget.branchData!['branchName'] ?? "Branch";
      _city = widget.branchData!['city'] ?? "";
      _isLoading = false;
    } else {
      _fetchShopDetails();
    }
  }

  Future<void> _fetchShopDetails() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      try {
        final doc = await FirebaseFirestore.instance.collection('shops').doc(user.uid).get();
        if (doc.exists) {
          if (mounted) {
            setState(() {
              _shopName = doc.data()?['shopName'] ?? "Trimly Salon";
              _city = doc.data()?['city'] ?? "Chennai";
              _isLoading = false;
            });
          }
        }
      } catch (e) {
        debugPrint("Error fetching shop details: $e");
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),

      // Admin AppBar - Hide or show back button based on view mode
      appBar: widget.isViewingFromMany
          ? AppBar(
              backgroundColor: const Color(0xff1f7a5a),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
              title: Text(
                _shopName,
                style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
            )
          : AdminAppBar(shopName: _shopName),

      // Admin Drawer - Hide if viewing from many
      endDrawer: widget.isViewingFromMany ? null : AdminDrawer(shopName: _shopName, city: _city, isManyBranch: false),

      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Color(0xff1f7a5a)))
          : SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ================= TODAY REVENUE =================
                    TodayRevenueCard(totalRevenue: 4200, yesterdayRevenue: 3800),

                    const SizedBox(height: 16),

                    // ================= MONTH REVENUE =================
                    MonthRevenueCard(totalRevenue: 12800),

                    const SizedBox(height: 16),

                    // ================= TREND INDICATOR =================
                    TrendIndicator(
                      isPositive: true,
                      percentage: 14.5,
                      compareText: "Compared to last month",
                    ),

                    const SizedBox(height: 16),

                    // ================= WEEKLY REVENUE CHART =================
                    WeeklyRevenueChart(
                      fetchWeeklyRevenue: (DateTime weekStart) async {
                        return [15000.0, 22000.0, 18000.0, 25000.0, 30000.0, 12000.0, 8000.0];
                      },
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
    );
  }
}

