import 'package:flutter/material.dart';

class TrendIndicator extends StatelessWidget {
  final bool isPositive; // true = growth, false = drop
  final double percentage; // eg: 12.5
  final String compareText; // eg: "Compared to yesterday"

  const TrendIndicator({
    super.key,
    required this.isPositive,
    required this.percentage,
    required this.compareText,
  });

  @override
  Widget build(BuildContext context) {
    final Color green = const Color(0xff1f7a5a);
    final Color red = Colors.redAccent;

    final Color indicatorColor = isPositive ? green : red;
    final IconData indicatorIcon = isPositive
        ? Icons.trending_up
        : Icons.trending_down;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          // ---------- ICON ----------
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: indicatorColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(indicatorIcon, color: indicatorColor, size: 26),
          ),

          const SizedBox(width: 14),

          // ---------- TEXT ----------
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isPositive
                      ? "+${percentage.toStringAsFixed(1)}%"
                      : "-${percentage.toStringAsFixed(1)}%",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: indicatorColor,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  compareText,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
