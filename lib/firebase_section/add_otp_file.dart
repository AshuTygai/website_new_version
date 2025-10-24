

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:website_new_version/custom_toast_widget.dart';

class AddOtpNumber {
  FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;

  Future<bool> addOtp({
    required String phoneNumber,
    required String otp,
    required BuildContext context,
    required GlobalKey key,
  }) async {
    try {
      await firebaseFirestore.collection("OtpCheck").doc(phoneNumber).set({
        "otp": otp,
      });
      return true;
    } catch (e) {
      if (context.mounted) {
        showCustomToast(
          context: context,
          buttonKey: key,
          message: e.toString(),
        );
        return false;
      }
      return false;
    }
  }

  Future<String> fetchOtp({required String phoneNumber}) async {
    try {
      DocumentSnapshot documentSnapshot =
          await firebaseFirestore.collection("OtpCheck").doc(phoneNumber).get();

      if (documentSnapshot.exists) {
        var data = documentSnapshot.data() as Map<String, dynamic>;

        // Handle different OTP formats (string or number)
        var otp = data["otp"];
        if (otp != null) {
          return otp.toString(); // Convert to string if it's a number
        }
      }

      return ""; // Return empty string if no OTP found
    } catch (e) {

      return ""; // Return empty string on error
    }
  }
}



