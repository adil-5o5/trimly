import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:trimly/staff/customer_details.dart';

class StaffCustomerDetails extends StatelessWidget {
  const StaffCustomerDetails({super.key});

  // 🔹 Mock data for TODAY only
  static final String today = DateFormat('dd MMM yyyy').format(DateTime.now());

  final List<Map<String, String>> todayCustomers = const [
    {"type": "Walk-in", "phone": "-", "service": "Hair Cut", "price": "250"},
    {
      "type": "Bill",
      "phone": "9876543210",
      "service": "Beard Trim",
      "price": "150",
    },
    {
      "type": "Bill",
      "phone": "9123456789",
      "service": "Facial",
      "price": "400",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),

      // ---------------- APP BAR ----------------
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Today's Customers",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => CustomerDetails()),
          ),
        ),
      ),

      // ---------------- BODY ----------------
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---------- DATE ----------
              Text(
                today,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade600,
                ),
              ),

              const SizedBox(height: 12),

              // ---------- TABLE ----------
              Expanded(
                child: todayCustomers.isEmpty
                    ? _emptyState()
                    : Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: DataTable(
                            headingRowHeight: 48,
                            dataRowHeight: 52,
                            columnSpacing: 20,
                            headingTextStyle: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                              color: Colors.black,
                            ),
                            dataTextStyle: const TextStyle(
                              fontSize: 13,
                              color: Colors.black87,
                            ),
                            columns: const [
                              DataColumn(label: Text("Type")),
                              DataColumn(label: Text("Phone")),
                              DataColumn(label: Text("Service")),
                              DataColumn(label: Text("Price")),
                            ],
                            rows: todayCustomers.map((customer) {
                              final bool isWalkIn =
                                  customer["type"] == "Walk-in";

                              return DataRow(
                                cells: [
                                  // -------- TYPE --------
                                  DataCell(
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: isWalkIn
                                            ? Colors.orange.withOpacity(0.15)
                                            : const Color(
                                                0xff1f7a5a,
                                              ).withOpacity(0.15),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        customer["type"]!,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: isWalkIn
                                              ? Colors.orange[700]
                                              : const Color(0xff1f7a5a),
                                        ),
                                      ),
                                    ),
                                  ),

                                  // -------- PHONE --------
                                  DataCell(
                                    Text(
                                      customer["phone"]!,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),

                                  // -------- SERVICE --------
                                  DataCell(
                                    Text(
                                      customer["service"]!.isEmpty
                                          ? "-"
                                          : customer["service"]!,
                                    ),
                                  ),

                                  // -------- PRICE --------
                                  DataCell(
                                    Text(
                                      "₹${customer["price"]}",
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xff1f7a5a),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            }).toList(),
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- EMPTY STATE ----------------
  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.people_outline, size: 48, color: Colors.grey.shade400),
          const SizedBox(height: 12),
          Text(
            "No customers today",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "Customers added today will appear here",
            style: TextStyle(fontSize: 13, color: Colors.grey.shade500),
          ),
        ],
      ),
    );
  }
}
