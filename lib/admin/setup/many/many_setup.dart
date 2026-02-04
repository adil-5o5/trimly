import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:trimly/admin/setup/many_code.dart';
import 'package:trimly/widgets/custombutton.dart';
import 'package:trimly/widgets/customtextfield.dart';
import 'many_setup_card.dart';

class ManySetup extends StatefulWidget {
  const ManySetup({super.key});

  @override
  State<ManySetup> createState() => _ManySetupState();
}

class BranchControllers {
  final TextEditingController name;
  final TextEditingController city;
  final FocusNode nameFocus;
  final FocusNode cityFocus;

  BranchControllers()
      : name = TextEditingController(),
        city = TextEditingController(),
        nameFocus = FocusNode(),
        cityFocus = FocusNode();

  void dispose() {
    name.dispose();
    city.dispose();
    nameFocus.dispose();
    cityFocus.dispose();
  }
}

class _ManySetupState extends State<ManySetup> {
  final List<BranchControllers> _branchControllers = [BranchControllers()];
  late TextEditingController shopNameController;
  late FocusNode shopNameFocusNode;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    shopNameController = TextEditingController();
    shopNameFocusNode = FocusNode();
  }

  @override
  void dispose() {
    shopNameController.dispose();
    shopNameFocusNode.dispose();
    for (var controller in _branchControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _saveDetails() async {
    if (shopNameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter shop name")),
      );
      return;
    }

    if (_branchControllers.length < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please add at least 2 branches")),
      );
      return;
    }

    for (var i = 0; i < _branchControllers.length; i++) {
      if (_branchControllers[i].name.text.isEmpty ||
          _branchControllers[i].city.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Please fill all details for Branch ${i + 1}")),
        );
        return;
      }
    }

    setState(() => _isLoading = true);

    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) throw Exception("User not logged in");

      final batch = FirebaseFirestore.instance.batch();
      final shopDoc = FirebaseFirestore.instance.collection('shops').doc(user.uid);

      batch.set(shopDoc, {
        'uid': user.uid,
        'shopName': shopNameController.text.trim(),
        'hasMultipleBranches': true,
        'setupCompleted': true,
        'createdAt': FieldValue.serverTimestamp(),
      });

      for (var i = 0; i < _branchControllers.length; i++) {
        final branchDoc = shopDoc.collection('branches').doc();
        
        // Generate a branch code
        const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
        final branchCode = List.generate(6, (_) => chars[Random().nextInt(chars.length)]).join();

        batch.set(branchDoc, {
          'branchId': branchDoc.id,
          'branchName': _branchControllers[i].name.text.trim(),
          'city': _branchControllers[i].city.text.trim(),
          'branchCode': branchCode,
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      await batch.commit();

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const ManyCode()),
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
            MediaQuery.of(context).viewInsets.bottom + 24,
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
                "Add your shop and branch details to get started",
                style: TextStyle(fontSize: 16, color: Colors.grey, height: 1.4),
              ),
              const SizedBox(height: 30),
              CustomTextfield(
                hintText: "Shop name",
                prefixIcon: Icons.store,
                keyboardType: TextInputType.name,
                controller: shopNameController,
                focusNode: shopNameFocusNode,
              ),
              const SizedBox(height: 30),
              ...List.generate(_branchControllers.length, (index) {
                return Column(
                  children: [
                    Stack(
                      children: [
                        ManySetupCard(
                          branchNumber: index + 1,
                          branchNameController: _branchControllers[index].name,
                          cityController: _branchControllers[index].city,
                          branchNameFocusNode: _branchControllers[index].nameFocus,
                          cityFocusNode: _branchControllers[index].cityFocus,
                        ),
                        if (_branchControllers.length > 1)
                          Positioned(
                            top: 8,
                            right: 8,
                            child: IconButton(
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Colors.redAccent,
                              ),
                              onPressed: () {
                                setState(() {
                                  _branchControllers[index].dispose();
                                  _branchControllers.removeAt(index);
                                });
                              },
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                  ],
                );
              }),
              const SizedBox(height: 10),
              CustomButton(
                text: "ADD BRANCH",
                isPrimary: false,
                showBorder: true,
                textColor: const Color(0xff1f7a5a),
                icon: Icons.add,
                onPressed: () {
                  setState(() {
                    _branchControllers.add(BranchControllers());
                  });
                },
              ),
              const SizedBox(height: 24),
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
