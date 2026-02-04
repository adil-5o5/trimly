import 'package:flutter/material.dart';

class ManyDashboardCard extends StatelessWidget {
  final String branchName;
  final double todayRevenue;
  final VoidCallback onTap;

  const ManyDashboardCard({
    super.key,
    required this.branchName,
    required this.todayRevenue,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xff1f7a5a);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // -------- Branch Name --------
            Text(
              branchName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),

            const Spacer(),

            // -------- Revenue Label --------
            const Text(
              "Today's Revenue",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),

            const SizedBox(height: 4),

            // -------- Revenue Amount --------
            Text(
              "₹ ${todayRevenue.toStringAsFixed(0)}",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: primaryGreen,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
