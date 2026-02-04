import 'package:flutter/material.dart';
import 'package:trimly/widgets/city_autocomplete_field.dart';
import 'package:trimly/widgets/customtextfield.dart';

class ManySetupCard extends StatelessWidget {
  final int branchNumber;
  final TextEditingController branchNameController;
  final TextEditingController cityController;
  final FocusNode branchNameFocusNode;
  final FocusNode cityFocusNode;

  const ManySetupCard({
    super.key,
    required this.branchNumber,
    required this.branchNameController,
    required this.cityController,
    required this.branchNameFocusNode,
    required this.cityFocusNode,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ---------------- Branch Title ----------------
          Text(
            "Branch $branchNumber",
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xff1f7a5a),
            ),
          ),

          const SizedBox(height: 16),

          // ---------------- Branch Name ----------------
          CustomTextfield(
            hintText: "Branch name",
            prefixIcon: Icons.store,
            keyboardType: TextInputType.name,
            controller: branchNameController,
            focusNode: branchNameFocusNode,
          ),

          const SizedBox(height: 14),

          // ---------------- Branch City ----------------
          CityAutocompleteField(
            controller: cityController,
            focusNode: cityFocusNode,
            hintText: "City",
          ),
        ],
      ),
    );
  }
}
