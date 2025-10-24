import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:website_new_version/web_section/form_page.dart';

class FootterPartSection extends StatelessWidget {
  final GlobalKey courseKey;
  final GlobalKey faqsKey;
  final GlobalKey demoKey;

  const FootterPartSection({
    super.key,
    required this.courseKey,
    required this.faqsKey,
    required this.demoKey,
  });

  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;
    double width = MediaQuery.of(context).size.width;
    return Container(
      color: Color(0xff101218),
      width: double.infinity,

      child:
          orientation == Orientation.landscape
              ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 60),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: width * 0.25,

                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: istPart(),
                        ),
                      ),

                      SizedBox(
                        width: width * 0.25,

                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: secondPart(context),
                        ),
                      ),

                      SizedBox(
                        width: width * 0.25,

                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: thirdPart(),
                        ),
                      ),

                      SizedBox(
                        width: width * 0.25,

                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: fourthPart(),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Divider(color: Colors.grey),
                  ),
                  SizedBox(height: 10),
                  AutoSizeText(
                    "Ⓑ 2025 Learn Flutter. All rights reserved",
                    maxLines: 1,
                    maxFontSize: 20,
                    minFontSize: 10,
                    stepGranularity: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  AutoSizeText(
                    maxLines: 1,
                    maxFontSize: 20,
                    minFontSize: 10,
                    stepGranularity: 1,
                    overflow: TextOverflow.ellipsis,
                    " Terms of service. Privacy Policy",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 90),
                ],
              )
              : portaitValue(width , context),
    );
  }

  Widget istPart() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AutoSizeText(
          "ABOUT",
          minFontSize: 12,
          maxFontSize: 20,
          stepGranularity: 1,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: Colors.white60,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 10),
        Row(
          children: [
            Icon(FontAwesomeIcons.flutter, color: Colors.blue, size: 30),
            SizedBox(width: 5),
            Text(
              "Learn\nFlutter",
              style: TextStyle(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        Text(
          "  Build Beautiful native\n  apps in record time",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget secondPart(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Quick Links",
          style: TextStyle(
            color: Colors.white60,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: 10),
        textButton("Courses", () {
          Scrollable.ensureVisible(
            courseKey.currentContext!,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        }),

        SizedBox(height: 10),
        textButton("Contacts", () {
          contactFormPopUP(context: context);
        }),

        SizedBox(height: 10),
        textButton("Faqs", () {
          Scrollable.ensureVisible(
            faqsKey.currentContext!,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        }),

        SizedBox(height: 10),
        textButton("Demo", () {
          Scrollable.ensureVisible(
            demoKey.currentContext!,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        }),
      ],
    );
  }

  Widget textButton(String text, VoidCallback onPressed) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget thirdPart() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Courses",
          style: TextStyle(
            color: Colors.white60,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: 10),
        textButton("Full Courses", () {}),

        SizedBox(height: 10),
        textButton("Dart Courses", () {}),

        SizedBox(height: 10),
        textButton("Firebase Courses", () {}),
      ],
    );
  }

  Widget fourthPart() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Contacts",
          style: TextStyle(
            color: Colors.white60,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 10),
        Text(
          "fluttersikho1@gmail.com",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 10),
        Text(
          "+91-9050997277",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget portaitValue(double width , BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(height: 60),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: width * 0.50,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: secondPart(context),
              ),
            ),
            SizedBox(
              width: width * 0.50,
              child: FittedBox(fit: BoxFit.scaleDown, child: fourthPart()),
            ),
          ],
        ),

        SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Divider(color: Colors.grey),
        ),
        SizedBox(height: 10),
        AutoSizeText(
          "Ⓑ 2025 Learn Flutter. All rights reserved",
          minFontSize: 12,
          maxFontSize: 20,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        AutoSizeText(
          " Terms of service. Privacy Policy",
          minFontSize: 12,
          maxFontSize: 20,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: 90),
      ],
    );
  }
}

