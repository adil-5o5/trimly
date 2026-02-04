import 'package:flutter/material.dart';
import 'package:trimly/admin/dashboard/many_dashbaord/admin_dashboard_manybranch.dart';

class CustomerPage extends StatefulWidget {
  const CustomerPage({super.key});

  @override
  State<CustomerPage> createState() => _CustomerPageState();
}

class _CustomerPageState extends State<CustomerPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  String _selectedFilter = "All";
  final List<String> _filters = ["All", "Walk-in", "Bill"];

  // ---------------- MOCK DATA (BACKEND READY) ----------------
  final Map<String, List<Map<String, dynamic>>> customersByMonth = {
    "January 2026": [
      {
        "type": "Walk-in",
        "phone": "-",
        "service": "Hair Cut",
        "price": "250",
        "date": "Jan 15",
        "time": "10:30 AM",
      },
      {
        "type": "Bill",
        "phone": "9876543210",
        "service": "Beard Trim",
        "price": "150",
        "date": "Jan 20",
        "time": "02:15 PM",
      },
    ],
    "February 2026": [
      {
        "type": "Bill",
        "phone": "9123456789",
        "service": "Facial",
        "price": "300",
        "date": "Feb 05",
        "time": "11:00 AM",
      },
      {
        "type": "Walk-in",
        "phone": "-",
        "service": "",
        "price": "100",
        "date": "Feb 10",
        "time": "03:30 PM",
      },
    ],
  };

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // ---------------- HELPERS ----------------
  List<Map<String, dynamic>> _filtered(List<Map<String, dynamic>> list) {
    if (_selectedFilter == "All") return list;
    return list.where((e) => e["type"] == _selectedFilter).toList();
  }

  int _totalRevenue() {
    int total = 0;
    customersByMonth.forEach((_, customers) {
      for (var c in customers) {
        total += int.tryParse(c["price"]) ?? 0;
      }
    });
    return total;
  }

  int _totalCustomers() {
    int total = 0;
    customersByMonth.forEach((_, customers) {
      total += customers.length;
    });
    return total;
  }

  // ---------------- UI ----------------
  @override
  Widget build(BuildContext context) {
    final isSmall = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),
      appBar: AppBar(
        title: const Text(
          "Customers",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const AdminDashboardManyBranch(),
              ),
            );
          },
        ),
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              // ---------------- STATS ----------------
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      _statCard(
                        "Total Customers",
                        _totalCustomers().toString(),
                        Icons.people_outline,
                        const Color(0xff1f7a5a),
                      ),
                      const SizedBox(width: 12),
                      _statCard(
                        "Total Revenue",
                        "₹${_totalRevenue()}",
                        Icons.currency_rupee,
                        const Color(0xff15b881),
                      ),
                    ],
                  ),
                ),
              ),

              // ---------------- FILTERS ----------------
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: _filters.map((f) {
                      final selected = _selectedFilter == f;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(f),
                          selected: selected,
                          onSelected: (_) {
                            setState(() => _selectedFilter = f);
                          },
                          selectedColor: const Color(
                            0xff1f7a5a,
                          ).withOpacity(0.15),
                          labelStyle: TextStyle(
                            color: selected
                                ? const Color(0xff1f7a5a)
                                : Colors.grey[700],
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 16)),

              // ---------------- MONTH SECTIONS ----------------
              SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  final entry = customersByMonth.entries.elementAt(index);
                  final customers = _filtered(entry.value);
                  if (customers.isEmpty) return const SizedBox.shrink();

                  return Padding(
                    padding: const EdgeInsets.all(16),
                    child: _monthTable(entry.key, customers, isSmall),
                  );
                }, childCount: customersByMonth.length),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- STATS CARD ----------------
  Widget _statCard(String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [color, color.withOpacity(0.8)]),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(title, style: const TextStyle(color: Colors.white70)),
          ],
        ),
      ),
    );
  }

  // ---------------- MONTH TABLE ----------------
  Widget _monthTable(
    String month,
    List<Map<String, dynamic>> customers,
    bool isSmall,
  ) {
    final monthRevenue = customers.fold<int>(
      0,
      (sum, c) => sum + (int.tryParse(c["price"]) ?? 0),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              month,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              "₹$monthRevenue",
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xff1f7a5a),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Table
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowHeight: 48,
              dataRowHeight: 52,
              columnSpacing: isSmall ? 24 : 36,
              columns: const [
                DataColumn(label: Text("TYPE")),
                DataColumn(label: Text("PHONE")),
                DataColumn(label: Text("SERVICE")),
                DataColumn(label: Text("PRICE")),
                DataColumn(label: Text("TIME")),
              ],
              rows: customers.map((c) {
                return DataRow(
                  cells: [
                    DataCell(
                      Text(
                        c["type"],
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: c["type"] == "Walk-in"
                              ? Colors.orange
                              : const Color(0xff1f7a5a),
                        ),
                      ),
                    ),
                    DataCell(Text(c["phone"])),
                    DataCell(Text(c["service"].isEmpty ? "-" : c["service"])),
                    DataCell(
                      Text(
                        "₹${c["price"]}",
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                    DataCell(Text("${c["date"]} • ${c["time"]}")),
                  ],
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }
}
