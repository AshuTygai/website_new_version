import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


import 'package:google_fonts/google_fonts.dart';
import 'package:website_new_version/web_section/custom_otp.dart';

void showFormDemo(BuildContext context, String courseName) {
  showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        insetPadding: EdgeInsets.symmetric(horizontal: 10),
        child: FormDemoClass(courseName: courseName),
      );
    },
  );
}

class FormDemoClass extends StatefulWidget {
  final String courseName;
  const FormDemoClass({super.key, required this.courseName});

  @override
  State<FormDemoClass> createState() => _FormDemoClassState();
}

class _FormDemoClassState extends State<FormDemoClass> {
  String dropDownMenu = "Student";

  final TextEditingController nameTextEditingController =
      TextEditingController();
  final TextEditingController phoneTextEditingController =
      TextEditingController();
  final ValueNotifier<String> phoneErorrValue = ValueNotifier<String>("");
  final ValueNotifier<String> nameErorrValue = ValueNotifier<String>("");
  final ValueNotifier<bool> flagValue = ValueNotifier<bool>(false);
  final ValueNotifier<bool> buttonElevated = ValueNotifier<bool>(false);

  final GlobalKey _buttonKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    Orientation orientation = MediaQuery.of(context).orientation;
    return Container(
      width: orientation == Orientation.landscape ? width * 0.5 : width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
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

            Center(
              child: AutoSizeText(
                " Book Demo - ${widget.courseName}",
                maxLines: 1,
                minFontSize: 13,
                maxFontSize: 20,
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.black,
                ),
              ),
            ),

            SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Name",
                style: GoogleFonts.inter(
                  color: Colors.grey,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: textField(
                textInputFormatter: [],
                textEditingController: nameTextEditingController,
              ),
            ),
            Center(
              child: ValueListenableBuilder(
                valueListenable: nameErorrValue,
                builder: (context, value, child) {
                  return Text(
                    value,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Mobile Number",
                style: GoogleFonts.inter(
                  color: Colors.grey,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: textField(
                textInputFormatter: [
                  LengthLimitingTextInputFormatter(10),
                  FilteringTextInputFormatter.digitsOnly,
                ],
                textEditingController: phoneTextEditingController,
              ),
            ),
            Center(
              child: ValueListenableBuilder(
                valueListenable: phoneErorrValue,
                builder: (context, value, child) {
                  return Text(
                    value,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Occupation",
                style: GoogleFonts.inter(
                  color: Colors.grey,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                width: double.infinity,
                height: 50,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    menuWidth: 300,
                    isExpanded: true,
                    focusColor: Colors.transparent,
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 10),

                    items: [
                      DropdownMenuItem<String>(
                        value: "Student",
                        child: Text("Student"),
                      ),
                      DropdownMenuItem<String>(
                        value: "Working Professional",
                        child: Text("Working Professional"),
                      ),
                      DropdownMenuItem<String>(
                        value: "HomeMaker",
                        child: Text("HomeMaker"),
                      ),
                      DropdownMenuItem<String>(
                        value: "Business Owner",
                        child: Text("Business Owner"),
                      ),
                      DropdownMenuItem<String>(
                        value: "Graduate",
                        child: Text("Graduate"),
                      ),
                      DropdownMenuItem<String>(
                        value: "Other",
                        child: Text("Other"),
                      ),
                    ],
                    onChanged: (newValue) {
                      setState(() {
                        dropDownMenu = newValue!;
                      });
                    },
                    value: dropDownMenu,
                    icon: Icon(
                      Icons.arrow_drop_down_circle,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                height: 40,
                width: double.infinity,
                child: Builder(
                  builder: (context) {
                    return ValueListenableBuilder(
                      valueListenable: buttonElevated,

                      builder: (context, value, child) {
                        return ElevatedButton(
                          key: _buttonKey,
                          onPressed:
                              buttonElevated.value == false
                                  ? () {
                                    print("Ashu");
                                    if (nameTextEditingController
                                        .text
                                        .isNotEmpty) {
                                      nameErorrValue.value = "";
                                      OtpGenrate(
                                        errorValue: phoneErorrValue,
                                        flagValue: flagValue,
                                        buttonElevated: buttonElevated,
                                      ).handlingContinueButton(
                                        value:
                                            phoneTextEditingController.text
                                                .trim(),
                                        context: context,
                                        buttonKey: _buttonKey,
                                        name:
                                            nameTextEditingController.text
                                                .trim(),
                                        occupation: dropDownMenu,
                                        courseName: widget.courseName,

                                      );
                                    } else {
                                      nameErorrValue.value =
                                          "Please enter your Name";
                                    }
                                  }
                                  : null,
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            backgroundColor: Colors.blue,
                          ),
                          child: Text(
                            "Apply Now",
                            style: GoogleFonts.inter(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget textField({
    required List<TextInputFormatter> textInputFormatter,
    required TextEditingController textEditingController,
  }) {
    return TextField(
      controller: textEditingController,
      inputFormatters: textInputFormatter,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(),
        focusedBorder: OutlineInputBorder(),
      ),
    );
  }
}

