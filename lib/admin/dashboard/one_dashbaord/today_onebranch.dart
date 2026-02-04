import 'package:flutter/material.dart';

class TodayRevenueCard extends StatelessWidget {
  final int totalRevenue;
  final int yesterdayRevenue;

  const TodayRevenueCard({
    super.key,
    required this.totalRevenue,
    required this.yesterdayRevenue,
  });

  @override
  Widget build(BuildContext context) {
    final bool isGrowth = totalRevenue >= yesterdayRevenue;
    final int difference = (totalRevenue - yesterdayRevenue).abs();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ---------- TITLE ----------
          const Text(
            "Today",
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 10),

          // ---------- AMOUNT ----------
          Text(
            "₹ $totalRevenue",
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.black,
              letterSpacing: -0.5,
            ),
          ),

          const SizedBox(height: 14),

          // ---------- TREND ----------
          Row(
            children: [
              Icon(
                isGrowth ? Icons.arrow_upward : Icons.arrow_downward,
                size: 18,
                color: isGrowth ? const Color(0xff1f7a5a) : Colors.redAccent,
              ),
              const SizedBox(width: 6),
              Text(
                isGrowth
                    ? "+₹$difference compared to yesterday"
                    : "-₹$difference compared to yesterday",
                style: TextStyle(
                  fontSize: 14,
                  color: isGrowth ? const Color(0xff1f7a5a) : Colors.redAccent,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
