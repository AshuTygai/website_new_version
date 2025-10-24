import 'package:flutter/material.dart';

import 'package:http/http.dart' as https;
import 'package:website_new_version/custom_toast_widget.dart';

Future<bool> sendOtp(
  String number,
  String otp,
  BuildContext context,
  GlobalKey key,
) async {
  final otpMessage = Uri.encodeComponent(
    "$otp, is your code from Learn Flutter Team. Don't share code with anyone.",
  );
  final uri = Uri.parse(
    "https://trigger.macrodroid.com/3adf01af-7481-4b72-901f-e24e548d62f2/sendOtp?phone=$number&msg=$otpMessage",
  );

  try {
    final res = await https.get(uri);
    if (res.statusCode == 200) {
      if (context.mounted) {
        showCustomToast(
          buttonKey: key,
          context: context,
          message: "Otp sent successfully",
        );
        return true;
      }
    } else {
      print("${res.statusCode}");
      if (context.mounted) {
        showCustomToast(
          buttonKey: key,
          context: context,
          message: "failed: ${res.statusCode} , Please try again",
        );

        return false;
      }
    }
  } catch (e) {
    if (context.mounted) {
      showCustomToast(buttonKey: key, context: context, message: e.toString());
    }
    return false;
  }
  return false;
}
