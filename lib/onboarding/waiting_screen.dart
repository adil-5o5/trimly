import 'package:flutter/material.dart';
import 'package:trimly/staff/customer_details.dart';
import 'package:trimly/widgets/custombutton.dart';
import 'package:trimly/widgets/customtextfield.dart';

class WaitingScreen extends StatefulWidget {
  const WaitingScreen({super.key});

  @override
  State<WaitingScreen> createState() => _WaitingScreenState();
}

class _WaitingScreenState extends State<WaitingScreen> {
  late TextEditingController _shopCodeController;
  late FocusNode _shopCodeFocusNode;

  @override
  void initState() {
    super.initState();
    _shopCodeController = TextEditingController();
    _shopCodeFocusNode = FocusNode();
  }

  @override
  void dispose() {
    _shopCodeController.dispose();
    _shopCodeFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            20,
            40,
            20,
            MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---------------- Title ----------------
              const Text(
                "Enter Shop Code",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 8),

              // ---------------- Helper Text ----------------
              const Text(
                "Ask your owner for the shop code to join the salon",
                style: TextStyle(fontSize: 16, color: Colors.grey, height: 1.4),
              ),

              const SizedBox(height: 30),

              // ---------------- Shop Code Input ----------------
              const Text(
                "Shop Code",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 6),

              CustomTextfield(
                prefixIcon: Icons.qr_code,
                hintText: "Enter shop code",
                keyboardType: TextInputType.text,
                maxLength: 10,
                onChanged: (String value) {},
                controller: _shopCodeController,
                focusNode: _shopCodeFocusNode,
              ),

              const SizedBox(height: 30),

              // ---------------- Continue Button ----------------
              CustomButton(
                text: "CONTINUE",
                onPressed: () {
                  // TODO: validate shop code & proceed
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => CustomerDetails()),
                  );
                },
              ),

              const SizedBox(height: 14),

              // ---------------- Note ----------------
              const Center(
                child: Text(
                  "If you don't have a shop code, please contact your Owner.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
