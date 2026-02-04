import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:trimly/admin/dashboard/one_dashbaord/admin_dashbaord_onebranch.dart';
import 'package:trimly/admin/dashboard/many_dashbaord/admin_dashboard_manybranch.dart';
import 'package:trimly/auth/phone_number_screen.dart';
import 'package:trimly/onboarding/onboarding_screen.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint("Firebase initialization error: $e");
  }
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  Future<Widget> _getInitialScreen() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return const PhoneNumberScreen();

    try {
      final doc = await FirebaseFirestore.instance.collection('shops').doc(user.uid).get();
      if (doc.exists && doc.data()?['setupCompleted'] == true) {
        final bool isMany = doc.data()?['hasMultipleBranches'] ?? false;
        return isMany ? const AdminDashboardManyBranch() : const AdminDashboardOneBranch();
      }
    } catch (e) {
      debugPrint("Error fetching user data: $e");
    }

    return const OnboardingScreen();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FutureBuilder<Widget>(
        future: _getInitialScreen(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(
                child: CircularProgressIndicator(color: Color(0xff1f7a5a)),
              ),
            );
          }
          return snapshot.data ?? const PhoneNumberScreen();
        },
      ),
    );
  }
}
