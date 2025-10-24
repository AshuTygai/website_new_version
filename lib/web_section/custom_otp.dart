import 'dart:math';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:website_new_version/custom_toast_widget.dart';
import 'package:website_new_version/firebase_section/add_otp_file.dart';
import 'package:website_new_version/genrate_otp.dart';
import 'package:website_new_version/web_section/otp_bottom_screen.dart';


class OtpGenrate {
  ValueNotifier<String> errorValue;
  ValueNotifier<bool> flagValue;
  ValueNotifier<bool> buttonElevated;

  OtpGenrate({
    required this.errorValue,
    required this.flagValue,
    required this.buttonElevated,
  });

  bool checkCorrectUserPhoneNumber(String value) {
    if (value.isEmpty) {
      errorValue.value = "Please enter your phone number";
      flagValue.value = false;
      return false;
    } else if (value.length != 10) {
      errorValue.value = "Please enter 10-digit correct phone number";
      flagValue.value = false;
      return false;
    } else {
      errorValue.value = "";
      flagValue.value = true;
      return true;
    }
  }

  // chle ab second function ki baat krte h

  String generateOtp() {
    final random = Random();
    int otp = 100000 + random.nextInt(900000);
    return otp.toString();
  }

  // 3rd work krte h ab sahi h baat yhe

  void handlingContinueButton({
    required String value,
    required String name,
    required String occupation,
    required String courseName,

    required BuildContext context,
    required GlobalKey buttonKey,
    bool changeBottomSheet = false,
  }) async {
    bool checkNumber = checkCorrectUserPhoneNumber(value);

    if (checkNumber) {
      showCustomToast(
        context: context,
        buttonKey: buttonKey,
        message: "Sending otp....",
      );
      buttonElevated.value = true;
    }
    var connectivityResult = await Connectivity().checkConnectivity();
    if (!connectivityResult.contains(ConnectivityResult.mobile) &&
        !connectivityResult.contains(ConnectivityResult.wifi)) {
      if (context.mounted) {
        showCustomToast(
          buttonKey: buttonKey,
          context: context,
          message: "No internet connection",
        );
      }
      buttonElevated.value = false;
      return;
    }

    if (flagValue.value) {
      String otp = generateOtp();

      bool addFlag = await AddOtpNumber().addOtp(
        phoneNumber: value.trim(),
        otp: otp.trim(),
        context: context,
        key: buttonKey,
      );

      if (addFlag) {
        bool otpFlag = await sendOtp(value.trim(), otp, context, buttonKey);
        buttonElevated.value = false;
        if (otpFlag) {
          changeBottomSheet == false
              ? otpBottomSheet(
                context,
                value.trim(),
                name,
                occupation,
                courseName,
              )
              : null;
          buttonElevated.value = false;
        } else {
          buttonElevated.value = false;
        }
      } else {
        buttonElevated.value = false;
      }
    } else {
      buttonElevated.value = false;
    }
  }
}
