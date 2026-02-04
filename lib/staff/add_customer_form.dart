import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trimly/services/number_formatter.dart';

class AddCustomerForm extends StatefulWidget {
  const AddCustomerForm({super.key});

  @override
  State<AddCustomerForm> createState() => _AddCustomerFormState();
}

class _AddCustomerFormState extends State<AddCustomerForm> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController phoneController = TextEditingController();
  final TextEditingController serviceController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  String customerType = "Walk-in";
  bool isFormValid = false;

  final Color primaryGreen = const Color(0xff1f7a5a);

  void _validateForm() {
    final phoneDigits = phoneController.text.replaceAll(' ', '').trim();

    final valid =
        priceController.text.trim().isNotEmpty &&
        (customerType == "Walk-in" || phoneDigits.length == 10);

    setState(() => isFormValid = valid);
  }

  void _saveCustomer() {
    if (!_formKey.currentState!.validate()) return;

    final String phoneForBackend = phoneController.text.replaceAll(' ', '');

    debugPrint("Customer Type: $customerType");
    debugPrint("Phone: $phoneForBackend");
    debugPrint("Service: ${serviceController.text}");
    debugPrint("Price: ${priceController.text}");

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Customer added successfully"),
        backgroundColor: primaryGreen,
        behavior: SnackBarBehavior.floating,
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withOpacity(0.35),
      child: SafeArea(
        top: false,
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
              left: 16,
              right: 16,
              top: 16,
            ),
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxWidth: 420),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Form(
                  key: _formKey,
                  onChanged: _validateForm,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // -------- TITLE --------
                      const Text(
                        "Add Customer",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        "Enter details quickly to continue billing",
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                      ),

                      const SizedBox(height: 20),

                      // -------- CUSTOMER TYPE --------
                      _label("Customer Type"),
                      DropdownButtonFormField<String>(
                        initialValue: customerType,
                        items: const [
                          DropdownMenuItem(
                            value: "Walk-in",
                            child: Text("Walk-in"),
                          ),
                          DropdownMenuItem(value: "Bill", child: Text("Bill")),
                        ],
                        onChanged: (value) {
                          setState(() {
                            customerType = value!;
                            phoneController.clear();
                          });
                          _validateForm();
                        },
                        decoration: _inputDecoration(Icons.person_outline),
                      ),

                      // -------- PHONE NUMBER --------
                      if (customerType == "Bill") ...[
                        const SizedBox(height: 14),
                        _label("Phone Number"),
                        TextFormField(
                          controller: phoneController,
                          keyboardType: TextInputType.number,
                          inputFormatters: [PhoneNumberFormatter()],
                          decoration: _inputDecoration(Icons.phone),
                          validator: (value) {
                            final digits = value?.replaceAll(' ', '') ?? '';
                            if (digits.length != 10) {
                              return "Enter valid 10 digit number";
                            }
                            return null;
                          },
                        ),
                      ],

                      const SizedBox(height: 14),

                      // -------- SERVICE --------
                      _label("Service (Optional)"),
                      TextFormField(
                        controller: serviceController,
                        decoration: _inputDecoration(Icons.content_cut),
                      ),

                      const SizedBox(height: 14),

                      // -------- PRICE --------
                      _label("Price"),
                      TextFormField(
                        controller: priceController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: _inputDecoration(Icons.currency_rupee),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Price required";
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 24),

                      // -------- SAVE BUTTON --------
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: isFormValid ? _saveCustomer : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isFormValid
                                ? primaryGreen
                                : primaryGreen.withOpacity(0.35),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: const Text(
                            "SAVE",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // -------- LABEL --------
  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
      ),
    );
  }

  // -------- INPUT DECORATION --------
  InputDecoration _inputDecoration(IconData icon) {
    return InputDecoration(
      prefixIcon: Icon(icon, color: Colors.grey),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: primaryGreen, width: 1.5),
      ),
    );
  }
}
