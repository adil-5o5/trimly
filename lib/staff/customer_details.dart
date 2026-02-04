import 'package:flutter/material.dart';
import 'package:trimly/navigation/staff/staff_appbar.dart';
import 'package:trimly/navigation/staff/staff_drawer.dart';
import 'package:trimly/staff/add_customer_form.dart';

class CustomerDetails extends StatelessWidget {
  const CustomerDetails({super.key});

  // 🔹 Mock read-only customer data (staff-added)
  final List<Map<String, String>> customers = const [
    {
      "type": "Walk-in",
      "phone": "-",
      "service": "Hair Cut",
      "price": "250",
      "date": "12 Jan",
    },
    {
      "type": "Bill",
      "phone": "9876543210",
      "service": "Beard Trim",
      "price": "150",
      "date": "12 Jan",
    },
    {
      "type": "Bill",
      "phone": "9123456789",
      "service": "Facial",
      "price": "400",
      "date": "13 Jan",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),

      // ---------------- STAFF APP BAR ----------------
      appBar: const StaffAppBar(shopName: "Trimly"),

      endDrawer: const StaffDrawer(
        shopName: "Trimly",
        branchName: "Main Branch",
        city: "Chennai",
      ),

      // ---------------- BODY ----------------
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---------- HEADER ----------
              const Text(
                "Today's Customers",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 12),

              // ---------- TABLE ----------
              Expanded(
                child: Container(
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
                        color: Colors.black,
                        fontSize: 13,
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
                        DataColumn(label: Text("Date")),
                      ],
                      rows: customers.map((customer) {
                        return DataRow(
                          cells: [
                            // Type
                            DataCell(
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: customer["type"] == "Walk-in"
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
                                    color: customer["type"] == "Walk-in"
                                        ? Colors.orange[700]
                                        : const Color(0xff1f7a5a),
                                  ),
                                ),
                              ),
                            ),

                            DataCell(Text(customer["phone"]!)),
                            DataCell(Text(customer["service"] ?? "-")),
                            DataCell(
                              Text(
                                "₹${customer["price"]}",
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xff1f7a5a),
                                ),
                              ),
                            ),
                            DataCell(Text(customer["date"]!)),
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

      // ---------------- FLOATING ADD CUSTOMER BUTTON ----------------
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xff1f7a5a),
        icon: const Icon(Icons.person_add, color: Colors.white),
        label: const Text(
          "Add Customer",
          style: TextStyle(color: Colors.white),
        ),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true, //  VERY IMPORTANT
            backgroundColor: Colors.transparent,
            useSafeArea: true,
            builder: (_) => const AddCustomerForm(),
          );
        },
      ),
    );
  }
}
