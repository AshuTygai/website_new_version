import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'loading indicator.dart';

class DemoSection extends StatefulWidget {
  const DemoSection({super.key});

  @override
  State<DemoSection> createState() => _DemoSectionState();
}

class _DemoSectionState extends State<DemoSection> {
  String dropDownMenu = "Full Course";
  final TextEditingController demoWhatsAppNumber = TextEditingController();
  final ValueNotifier<String> demoWhatsAppNumberValue = ValueNotifier<String>(
    "",
  );
  final ValueNotifier<bool> perfectValue = ValueNotifier<bool>(false);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Center(
      child: Container(
        width: double.infinity,
        height: 400,
        color: Color(0xffEFF0F0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 10),
            AutoSizeText(
              "Want to try before you Buy?",
              maxLines: 1,
              maxFontSize: 30,
              minFontSize: 17,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.inter(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 10),
            AutoSizeText(
              "Get Free demo video",
              maxLines: 1,
              maxFontSize: 17,
              minFontSize: 14,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.inter(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),
            textField(width),
            ValueListenableBuilder(
              valueListenable: demoWhatsAppNumberValue,
              builder: (context, value, child) {
                return Text(
                  value,
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: Colors.red,
                  ),
                );
              },
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Container(
                width: width >= 500 ? 400 : width,
                height: 50,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    menuWidth: 200,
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
                        value: "Full Course",
                        child: Text("Full Course"),
                      ),
                      DropdownMenuItem<String>(
                        value: "Dart Course",
                        child: Text("Dart Course"),
                      ),
                      DropdownMenuItem<String>(
                        value: "Firebase Course",
                        child: Text("Firebase Course"),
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

            SizedBox(height: 10),
            SizedBox(
              height: 50,
              width: (width * 0.6696).clamp(250, 350),
              child: ElevatedButton(
                onPressed: () {
                  perfectWhatsAppValue(demoWhatsAppNumber.text);

                  if (perfectValue.value) {
                    contactFormPopUPNEXT(
                      context: context,
                      changeWork: true,
                      demoWhatsAppNumber: demoWhatsAppNumber.text,
                      courseName: dropDownMenu,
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
                  "Send Demo",
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget textField(double width) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: SizedBox(
        width: width >= 500 ? 400 : width,
        child: TextField(
          inputFormatters: [
            LengthLimitingTextInputFormatter(10),
            FilteringTextInputFormatter.digitsOnly,
          ],
          controller: demoWhatsAppNumber,
          decoration: InputDecoration(
            hintText: "Please enter WhatsApp Number",
            prefixIcon: Icon(FontAwesomeIcons.whatsapp, color: Colors.green),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ),
    );
  }

  void perfectWhatsAppValue(String value) {
    if (value.isEmpty) {
      demoWhatsAppNumberValue.value = "Please enter the number";
      perfectValue.value = false;
    } else if (value.length != 10) {
      demoWhatsAppNumberValue.value = "Please enter your correct Number";
      perfectValue.value = false;
    } else {
      demoWhatsAppNumberValue.value = "";
      perfectValue.value = true;
    }
  }
}

