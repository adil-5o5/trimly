import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trimly/admin/dashboard/many_dashbaord/admin_dashboard_manybranch.dart';
import 'package:trimly/widgets/custombutton.dart';

class AddServicePage extends StatefulWidget {
  const AddServicePage({super.key});

  @override
  State<AddServicePage> createState() => _AddServicePageState();
}

class _AddServicePageState extends State<AddServicePage> {
  final TextEditingController _serviceController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  final List<Map<String, String>> _services = [];

  void _addService() {
    final name = _serviceController.text.trim();
    final price = _priceController.text.trim();

    if (name.isEmpty || price.isEmpty) {
      _showSnack("Enter service name & price", true);
      return;
    }

    setState(() {
      _services.add({"name": name, "price": price});
      _serviceController.clear();
      _priceController.clear();
    });

    FocusScope.of(context).unfocus();
    _showSnack("Service added", false);
  }

  void _showSnack(String text, bool isError) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: isError ? Colors.red : const Color(0xff1f7a5a),
        content: Text(text),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: Colors.grey),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xff1f7a5a), width: 1.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Add Services",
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
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            16,
            16,
            16,
            MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---- SERVICE NAME ----
              const Text(
                "Service Name",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _serviceController,
                decoration: _inputDecoration(
                  "Eg: Hair Cut, Beard Trim",
                  Icons.cut,
                ),
              ),

              const SizedBox(height: 20),

              // ---- PRICE ----
              const Text(
                "Service Price",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _priceController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: false,
                ),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: _inputDecoration("Eg: 250", Icons.currency_rupee),
              ),

              const SizedBox(height: 28),

              // ---- ADD BUTTON ----
              CustomButton(text: "ADD SERVICE", onPressed: _addService),

              const SizedBox(height: 30),

              // ---- SERVICES LIST ----
              if (_services.isNotEmpty)
                const Text(
                  "Added Services",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

              const SizedBox(height: 12),

              ..._services.asMap().entries.map((entry) {
                final index = entry.key;
                final service = entry.value;

                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            service["name"]!,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "₹${service["price"]}",
                            style: const TextStyle(
                              color: Color(0xff1f7a5a),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.delete_outline,
                          color: Colors.redAccent,
                        ),
                        onPressed: () {
                          setState(() => _services.removeAt(index));
                        },
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
