import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:trimly/admin/setup/one_code.dart';
import 'package:trimly/widgets/city_autocomplete_field.dart';
import 'package:trimly/widgets/custombutton.dart';
import 'package:trimly/widgets/customtextfield.dart';

class OneSetup extends StatefulWidget {
  const OneSetup({super.key});

  @override
  State<OneSetup> createState() => _OneSetupState();
}

class _OneSetupState extends State<OneSetup> {
  final TextEditingController _shopNameController = TextEditingController();
  final TextEditingController _areaController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final FocusNode _shopNameFocus = FocusNode();
  final FocusNode _areaFocus = FocusNode();
  final FocusNode _cityFocus = FocusNode();
  bool _isLoading = false;

  void _saveDetails() async {
    if (_shopNameController.text.isEmpty ||
        _areaController.text.isEmpty ||
        _cityController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all details")),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) throw Exception("User not logged in");

      // Generate a simple branch code
      const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
      final shopCode = List.generate(6, (_) => chars[Random().nextInt(chars.length)]).join();

      await FirebaseFirestore.instance.collection('shops').doc(user.uid).set({
        'uid': user.uid,
        'shopName': _shopNameController.text.trim(),
        'area': _areaController.text.trim(),
        'city': _cityController.text.trim(),
        'shopCode': shopCode,
        'hasMultipleBranches': false,
        'setupCompleted': true,
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const OneCode()),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error saving details: $e")),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            24,
            40,
            24,
            MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Set up your shop",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Tell us a few details to personalize your experience",
                style: TextStyle(fontSize: 16, color: Colors.grey, height: 1.4),
              ),
              const SizedBox(height: 30),
              const Text(
                "Shop Name",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 6),
              CustomTextfield(
                hintText: "Enter shop name",
                prefixIcon: Icons.store,
                keyboardType: TextInputType.name,
                controller: _shopNameController,
                focusNode: _shopNameFocus,
              ),
              const SizedBox(height: 20),
              const Text(
                "Area",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 6),
              CustomTextfield(
                hintText: "Enter area",
                prefixIcon: Icons.location_on,
                keyboardType: TextInputType.streetAddress,
                controller: _areaController,
                focusNode: _areaFocus,
              ),
              const SizedBox(height: 20),
              const Text(
                "City",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 6),
              CityAutocompleteField(
                controller: _cityController,
                focusNode: _cityFocus,
              ),
              const SizedBox(height: 40),
              _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(color: Color(0xff1f7a5a)))
                  : CustomButton(
                      text: "CONTINUE",
                      onPressed: _saveDetails,
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
