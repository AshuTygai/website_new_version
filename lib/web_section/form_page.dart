import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'loading indicator.dart';

void contactFormPopUP({required BuildContext context }) {
  showDialog(
    context: context,
    builder: (context) {
      Orientation orientation = MediaQuery.of(context).orientation;
      return Dialog(
        insetPadding: EdgeInsets.symmetric(horizontal: 20),
        child:
            orientation == Orientation.portrait
                ? SizedBox(

                  width: MediaQuery.of(context).size.width,
                  child: FormPage(),
                )
                : FormPage(),
      );
    },
  );
}

class FormPage extends StatefulWidget {
  FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final TextEditingController nameTextEditingController =
      TextEditingController();

  final TextEditingController phoneTextEditingController =
      TextEditingController();

  final TextEditingController whatsAppTextEditingController =
      TextEditingController();

  final TextEditingController stateTextEditingController =
      TextEditingController();

  // handle contact me okay sahi h
  final ValueNotifier<String> nameValue = ValueNotifier<String>("");

  final ValueNotifier<String> phoneValue = ValueNotifier<String>("");

  final ValueNotifier<String> whatsApValue = ValueNotifier<String>("");

  final ValueNotifier<String> stateValue = ValueNotifier<String>("");

  // hnadle value
  final ValueNotifier<bool> nameBoolValue = ValueNotifier<bool>(false);

  final ValueNotifier<bool> phoneBoolValue = ValueNotifier<bool>(false);

  final ValueNotifier<bool> whatsAppBoolValue = ValueNotifier<bool>(false);

  final ValueNotifier<bool> stateBoolValue = ValueNotifier<bool>(false);

  @override
  Widget build(BuildContext context) {
    final Orientation orientation = MediaQuery.of(context).orientation;

    return orientation == Orientation.portrait
        ? poraittiWidget(context)
        : landscapedesign(context);
  }

  Widget poraittiWidget(BuildContext context) {
    return SingleChildScrollView(
      reverse: true,
      child: Container(
        width: MediaQuery.of(context).size.width,

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),

        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,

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
            SizedBox(height: 10),
            AutoSizeText(
              maxLines: 1,
              maxFontSize: 22,
              minFontSize: 15,
              stepGranularity: 1,

              "App Development Program",
              style: GoogleFonts.inter(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 30),
            textField(
              yourName: "Your Name",
              textEditingController: nameTextEditingController,
              icons: Icon(FontAwesomeIcons.user),
              color: Colors.orangeAccent,
            ),

            textFieldCorrect(value: nameValue),
            SizedBox(height: 10),
            textField(
              textEditingController: phoneTextEditingController,

              yourName: "Phone Number",
              icons: Icon(FontAwesomeIcons.phone),
              color: Colors.blue,
              textInputFormatter: [
                LengthLimitingTextInputFormatter(10),
                FilteringTextInputFormatter.digitsOnly,
              ],
            ),
            textFieldCorrect(value: phoneValue),
            SizedBox(height: 10),
            textField(
              textEditingController: whatsAppTextEditingController,

              yourName: "WhatsApp Number",
              icons: Icon(FontAwesomeIcons.whatsapp),
              color: Colors.green,
              textInputFormatter: [
                LengthLimitingTextInputFormatter(10),
                FilteringTextInputFormatter.digitsOnly,
              ],
            ),
            textFieldCorrect(value: whatsApValue),
            SizedBox(height: 10),
            textField(
              textEditingController: stateTextEditingController,

              yourName: "Your State",
              icons: Icon(FontAwesomeIcons.locationDot),
              color: Colors.red,
            ),
            textFieldCorrect(value: stateValue),
            SizedBox(height: 30),
            SizedBox(
              height: 40,
              width: MediaQuery.of(context).size.width * 0.75,

              child: ElevatedButton(
                onPressed: () {
                  contactMeButtonFlagPressed(
                    nameText: nameTextEditingController.text,
                    phoneText: phoneTextEditingController.text,
                    whatsAppText: whatsAppTextEditingController.text,
                    stateText: stateTextEditingController.text,
                  );
                  if (phoneBoolValue.value &&
                      nameBoolValue.value &&
                      stateBoolValue.value &&
                      whatsAppBoolValue.value) {
                    Navigator.pop(context);
                    contactFormPopUPNEXT(
                      context: context,
                      name: nameTextEditingController.text,
                      phoneNumber: phoneTextEditingController.text,
                      whatsAppNumber: whatsAppTextEditingController.text,
                      state: stateTextEditingController.text,
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: AutoSizeText(
                  minFontSize: 15,
                  maxFontSize: 22,
                  maxLines: 1,
                  stepGranularity: 1,
                  "Contact Me",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget landscapedesign(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        width: MediaQuery.of(context).size.width * 0.5,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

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
            AutoSizeText(
              "App Development Program",
              maxLines: 1,
              minFontSize: 20,
              maxFontSize: 32,
              stepGranularity: 1,
              style: GoogleFonts.inter(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 30),
            textField(
              textEditingController: nameTextEditingController,
              yourName: "Your Name",
              icons: Icon(FontAwesomeIcons.user),
              color: Colors.orangeAccent,
            ),
            textFieldCorrect(value: nameValue),
            SizedBox(height: 10),
            textField(
              textEditingController: phoneTextEditingController,
              yourName: "Phone Number",
              icons: Icon(FontAwesomeIcons.phone),
              color: Colors.blue,
              textInputFormatter: [
                LengthLimitingTextInputFormatter(10),
                FilteringTextInputFormatter.digitsOnly,
              ],
            ),
            textFieldCorrect(value: phoneValue),
            SizedBox(height: 10),
            textField(
              textEditingController: whatsAppTextEditingController,
              yourName: "WhatsApp Number",
              icons: Icon(FontAwesomeIcons.whatsapp),
              color: Colors.green,
              textInputFormatter: [
                LengthLimitingTextInputFormatter(10),
                FilteringTextInputFormatter.digitsOnly,
              ],
            ),
            textFieldCorrect(value: whatsApValue),
            SizedBox(height: 10),
            textField(
              textEditingController: stateTextEditingController,
              yourName: "Your State",
              icons: Icon(FontAwesomeIcons.locationDot),
              color: Colors.red,
            ),
            textFieldCorrect(value: stateValue),
            SizedBox(height: 30),
            SizedBox(
              height: 50,
              width: 350,

              child: ElevatedButton(
                onPressed: () {
                  contactMeButtonFlagPressed(
                    nameText: nameTextEditingController.text,
                    phoneText: phoneTextEditingController.text,
                    whatsAppText: whatsAppTextEditingController.text,
                    stateText: stateTextEditingController.text,
                  );
                  if (phoneBoolValue.value &&
                      nameBoolValue.value &&
                      stateBoolValue.value &&
                      whatsAppBoolValue.value) {
                    Navigator.pop(context);
                    contactFormPopUPNEXT(
                      context: context,
                      name: nameTextEditingController.text,
                      phoneNumber: phoneTextEditingController.text,
                      whatsAppNumber: whatsAppTextEditingController.text,
                      state: stateTextEditingController.text,
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  "Contact Me",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget textFieldCorrect({required ValueListenable<String> value}) {
    return ValueListenableBuilder(
      valueListenable: value,
      builder: (context, valueChild, child) {
        return Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Text(
            valueChild,
            style: GoogleFonts.inter(
              color: Colors.red,
              fontSize: 14,

              fontWeight: FontWeight.bold,
            ),
          ),
        );
      },
    );
  }

  Widget textField({
    required String yourName,
    required Widget icons,
    required Color color,
    List<TextInputFormatter> textInputFormatter = const [],
    required TextEditingController textEditingController,
  }) {
    return Material(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Container(
          decoration: BoxDecoration(color: Colors.white),

          child: TextField(
            controller: textEditingController,
            inputFormatters: textInputFormatter,
            decoration: InputDecoration(
              hintText: yourName,
              prefixIcon: icons,

              prefixIconColor: color,
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.black),
                borderRadius: BorderRadius.circular(10),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.black),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void contactMeButtonFlagPressed({
    required String nameText,
    required String phoneText,
    required String whatsAppText,
    required String stateText,
  }) {
    // Phone Validation
    if (phoneText.isEmpty) {
      phoneValue.value = "Please enter your mobile number";
    } else if (phoneText.length != 10) {
      phoneValue.value = "Please enter a valid 10-digit mobile number";
    } else {
      phoneValue.value = "";
      phoneBoolValue.value = true;
    }

    // WhatsApp Validation
    if (whatsAppText.isEmpty) {
      whatsApValue.value = "Please enter your WhatsApp number";
    } else if (whatsAppText.length != 10) {
      whatsApValue.value = "Please enter a valid 10-digit WhatsApp number";
    } else {
      whatsApValue.value = "";
      whatsAppBoolValue.value = true;
    }

    // Name Validation
    if (nameText.isEmpty) {
      nameValue.value = "Please enter your name";
    } else {
      nameValue.value = "";
      nameBoolValue.value = true;
    }

    // State Validation
    if (stateText.isEmpty) {
      stateValue.value = "Please enter your state";
    } else {
      stateValue.value = "";
      stateBoolValue.value = true;
    }
  }
}

