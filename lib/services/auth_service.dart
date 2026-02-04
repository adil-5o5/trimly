import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthService {
  FirebaseAuth get _auth => FirebaseAuth.instance;

  static String? _verificationId;

  // Send OTP
  Future<void> sendOtp({
    required String phoneNumber,
    required Function(String code) onCodeSent,
    required Function(FirebaseAuthException e) onError,
  }) async {
    try {
      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          // This only happens on Android with certain configurations
          await _auth.signInWithCredential(credential);
        },
        verificationFailed: (FirebaseAuthException e) {
          onError(e);
        },
        codeSent: (String verificationId, int? resendToken) {
          _verificationId = verificationId;
          onCodeSent(verificationId);
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          _verificationId = verificationId;
        },
      );
    } catch (e) {
      debugPrint("Error sending OTP: $e");
    }
  }

  // Verify OTP
  Future<UserCredential?> verifyOtp({
    required String otp,
    required Function(String error) onError,
  }) async {
    try {
      if (_verificationId == null) {
        onError("Verification ID is null. Try sending OTP again.");
        return null;
      }

      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: _verificationId!,
        smsCode: otp,
      );

      return await _auth.signInWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      onError(e.message ?? "Verification failed");
      return null;
    } catch (e) {
      onError("An unknown error occurred");
      return null;
    }
  }

  // Logout
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // Get current user
  User? get currentUser => _auth.currentUser;
}
