import 'dart:async';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:website_new_version/custom_toast_widget.dart';
import 'package:website_new_version/firebase_section/add_data_course_user_details.dart';
import 'package:website_new_version/firebase_section/add_otp_file.dart';
import 'package:website_new_version/web_section/custom_otp.dart';

void otpBottomSheet(
  BuildContext context,
  String userNumber,
  String userName,
  String occupation,
  String courseName,
) {
  showModalBottomSheet(
    isScrollControlled: true,
    isDismissible: false,
    enableDrag: false,
    context: context,
    builder: (context) {
      return Container(
        height: MediaQuery.of(context).size.height * 0.87,
        width: MediaQuery.of(context).size.width,

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: BottomChild(
          userPhoneNumber: userNumber,
          userName: userName,
          userOccupation: occupation,
          courseName: courseName,
        ),
      );
    },
  );
}

class BottomChild extends StatefulWidget {
  final String userPhoneNumber;
  final String userName;
  final String userOccupation;
  final String courseName;

  const BottomChild({
    super.key,
    required this.userPhoneNumber,
    required this.userName,
    required this.userOccupation,
    required this.courseName,
  });

  @override
  State<BottomChild> createState() => _BottomChildState();
}

class _BottomChildState extends State<BottomChild> {
  late TextEditingController firstController;

  late TextEditingController secondController;

  late TextEditingController thirdController;

  late TextEditingController fourthController;

  late TextEditingController fifthController;

  late TextEditingController sixthController;

  final ValueNotifier<String> otpErrorValue = ValueNotifier("");
  final ValueNotifier<int> secondsValue = ValueNotifier(120);
  final ValueNotifier<bool> changeWidget = ValueNotifier(false);
  final ValueNotifier<String> errorValue = ValueNotifier<String>("");
  final ValueNotifier<bool> flagValue = ValueNotifier<bool>(false);
  final ValueNotifier<bool> buttonElevated = ValueNotifier<bool>(false);

  final GlobalKey _buttonKey = GlobalKey();

  @override
  void initState() {
    super.initState();

    firstController = TextEditingController();
    secondController = TextEditingController();
    thirdController = TextEditingController();
    fourthController = TextEditingController();
    fifthController = TextEditingController();
    sixthController = TextEditingController();
    secondDecrease();
  }

  void secondDecrease() {
    if (secondsValue.value >= 1) {
      Timer.periodic(Duration(seconds: 1), (timer) {
        secondsValue.value--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.close, color: Colors.blue, size: 30),
            ),
          ],
        ),
        SizedBox(height: 30),
        SizedBox(
          width: double.infinity,
          child: Center(
            child: Text(
              "Verify OTP",

              style: GoogleFonts.inter(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: AutoSizeText(
            "Please enter the 6-digit code sent to you at",
            maxFontSize: 17,
            minFontSize: 14,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.inter(
              color: Colors.grey,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            "+91-${widget.userPhoneNumber}",
            style: GoogleFonts.inter(
              color: Colors.grey,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(height: 20),
        changeTextField(width),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Center(
            child: ValueListenableBuilder(
              valueListenable: otpErrorValue,
              builder: (context, value, child) {
                return Text(
                  value,
                  style: GoogleFonts.inter(
                    color: Colors.red,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                );
              },
            ),
          ),
        ),
        SizedBox(height: 20),
        Center(
          child: Builder(
            builder: (context) {
              return SizedBox(
                height: 50,
                width: (width * 0.66).clamp(150, 350),
                child: ElevatedButton(
                  key: _buttonKey,
                  onPressed: () async {
                    String userOtp =
                        "${firstController.text.trim()}" +
                        "${secondController.text.trim()}" +
                        "${thirdController.text.trim()}" +
                        "${fourthController.text.trim()}" +
                        "${fifthController.text.trim()}" +
                        "${sixthController.text.trim()}";

                    handleOtp(context: context, userOtp: userOtp);
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(300, 50),
                    backgroundColor: Colors.blue,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: ValueListenableBuilder(
                    valueListenable: changeWidget,
                    builder: (context, value, child) {
                      return value == false
                          ? FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              "Continue",
                              style: GoogleFonts.inter(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                color: Colors.white,
                              ),
                            ),
                          )
                          : SizedBox(
                            height: 50,
                            width: width * 0.66.clamp(150, 350),
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 3,
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    "Continue",
                                    style: GoogleFonts.inter(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                    },
                  ),
                ),
              );
            },
          ),
        ),
        SizedBox(height: 20),
        ValueListenableBuilder(
          valueListenable: secondsValue,
          builder: (context, value, child) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child:
                  value >= 1
                      ? RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "Didn’t receive OTP?",

                              style: GoogleFonts.inter(
                                fontSize: 15,
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            TextSpan(
                              text: " Resend Otp in $value sec",
                              style: GoogleFonts.inter(
                                fontSize: 17,
                                color: Colors.blue,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      )
                      : RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "Didn’t receive OTP?",

                              style: GoogleFonts.inter(
                                fontSize: 15,
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            TextSpan(
                              recognizer:
                                  TapGestureRecognizer()
                                    ..onTap = () {
                                      secondsValue.value = 120;
                                      secondDecrease();
                                      firstController.clear();
                                      secondController.clear();
                                      thirdController.clear();
                                      fourthController.clear();
                                      fifthController.clear();
                                      sixthController.clear();
                                      OtpGenrate(
                                        errorValue: errorValue,
                                        flagValue: flagValue,
                                        buttonElevated: buttonElevated,
                                      ).handlingContinueButton(
                                        value: widget.userPhoneNumber.trim(),
                                        context: context,
                                        buttonKey: _buttonKey,
                                        name: widget.userName,
                                        occupation: widget.userOccupation,
                                        courseName: widget.courseName,
                                        changeBottomSheet: true,
                                      );
                                    },
                              text: " Resend Otp",
                              style: GoogleFonts.inter(
                                fontSize: 17,
                                color: Colors.blue,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
            );
          },
        ),
      ],
    );
  }

  Widget otpTextField({
    required BuildContext context,
    required TextEditingController textEditingController,
    required double width,
    required double height,
  }) {
    return SizedBox(
      height: height,
      width: width,
      child: TextField(
        controller: textEditingController,

        onChanged: (value) {
          if (value.length == 1) {
            FocusScope.of(context).nextFocus();
          }
        },
        inputFormatters: [
          LengthLimitingTextInputFormatter(1),
          FilteringTextInputFormatter.digitsOnly,
        ],
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }

  Widget changeTextField(double width) {
    if (width <= 350) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          otpTextField(
            context: context,
            textEditingController: firstController,
            height: 55,
            width: 45,
          ),

          otpTextField(
            context: context,
            textEditingController: secondController,
            height: 55,
            width: 45,
          ),

          otpTextField(
            context: context,
            textEditingController: thirdController,
            height: 55,
            width: 45,
          ),

          otpTextField(
            context: context,
            textEditingController: fourthController,
            height: 55,
            width: 45,
          ),

          otpTextField(
            context: context,
            textEditingController: fifthController,
            height: 55,
            width: 45,
          ),

          otpTextField(
            context: context,
            textEditingController: sixthController,
            height: 55,
            width: 45,
          ),
        ],
      );
    } else if (width > 350 && width <= 600) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          otpTextField(
            context: context,
            textEditingController: firstController,
            height: 60,
            width: 50,
          ),
          SizedBox(width: 7),
          otpTextField(
            context: context,
            textEditingController: secondController,
            height: 60,
            width: 50,
          ),
          SizedBox(width: 7),

          otpTextField(
            context: context,
            textEditingController: thirdController,
            height: 60,
            width: 50,
          ),
          SizedBox(width: 7),
          otpTextField(
            context: context,
            textEditingController: fourthController,
            height: 60,
            width: 50,
          ),
          SizedBox(width: 7),
          otpTextField(
            context: context,
            textEditingController: fifthController,
            height: 60,
            width: 50,
          ),
          SizedBox(width: 7),
          otpTextField(
            context: context,
            textEditingController: sixthController,
            height: 60,
            width: 50,
          ),
        ],
      );
    } else if (width > 600) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          otpTextField(
            context: context,
            textEditingController: firstController,
            height: 64,
            width: 68,
          ),
          SizedBox(width: 10),
          otpTextField(
            context: context,
            textEditingController: secondController,
            height: 64,
            width: 68,
          ),
          SizedBox(width: 10),

          otpTextField(
            context: context,
            textEditingController: thirdController,
            height: 64,
            width: 68,
          ),
          SizedBox(width: 10),
          otpTextField(
            context: context,
            textEditingController: fourthController,
            height: 64,
            width: 68,
          ),
          SizedBox(width: 10),
          otpTextField(
            context: context,
            textEditingController: fifthController,
            height: 64,
            width: 68,
          ),
          SizedBox(width: 10),
          otpTextField(
            context: context,
            textEditingController: sixthController,
            height: 64,
            width: 68,
          ),
        ],
      );
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        otpTextField(
          context: context,
          textEditingController: firstController,
          height: 64,
          width: 68,
        ),
        SizedBox(width: 10),
        otpTextField(
          context: context,
          textEditingController: secondController,
          height: 64,
          width: 68,
        ),
        SizedBox(width: 10),

        otpTextField(
          context: context,
          textEditingController: thirdController,
          height: 64,
          width: 68,
        ),
        SizedBox(width: 10),
        otpTextField(
          context: context,
          textEditingController: fourthController,
          height: 64,
          width: 68,
        ),
        SizedBox(width: 10),
        otpTextField(
          context: context,
          textEditingController: fifthController,
          height: 64,
          width: 68,
        ),
        SizedBox(width: 10),
        otpTextField(
          context: context,
          textEditingController: sixthController,
          height: 64,
          width: 68,
        ),
      ],
    );
  }

  void handleOtp({
    required BuildContext context,
    required String userOtp,
  }) async {
    var connectivityResult = await Connectivity().checkConnectivity();

    if (!connectivityResult.contains(ConnectivityResult.mobile) &&
        !connectivityResult.contains(ConnectivityResult.wifi)) {
      if (context.mounted) {
        showCustomToast(
          context: context,
          buttonKey: _buttonKey,
          message: "No Internet Connection",
        );
        return;
      }
      return;
    }

    changeWidget.value = true;
    String otp = await AddOtpNumber().fetchOtp(
      phoneNumber: widget.userPhoneNumber.trim(),
    );
    if (secondsValue.value > 1) {
      if (otp.isNotEmpty) {
        if (otp == userOtp) {
          // yha work krna h iska
          AddDataCourseUserDetails().bookDemo(
            userName: widget.userName,
            phoneNumber: widget.userPhoneNumber,
            occupation: widget.userOccupation,
            courseName: widget.courseName,
          );
          otpErrorValue.value = "";
          context.go(
            "/thank-you",
            extra: {
              'number': widget.userPhoneNumber,
              'courseName': widget.courseName,
              'name': widget.userName,
            },
          );
          changeWidget.value = false;
        } else {
          otpErrorValue.value = "Please enter vaild otp";
          changeWidget.value = false;
        }
      } else {
        otpErrorValue.value = "Please enter vaild otp";
        changeWidget.value = false;
      }
    } else {
      if (context.mounted) {
        showCustomToast(
          context: context,
          buttonKey: _buttonKey,
          message: "Otp expired, Please Resend otp",
        );
        changeWidget.value = false;
      }
    }
  }
}
