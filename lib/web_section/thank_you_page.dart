import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';


import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:website_new_version/send_sms.dart';

class ThankYouPage extends StatefulWidget {
  final String number;
  final String name;
  final String courseName;
  const ThankYouPage({
    super.key,
    required this.number,
    required this.courseName,
    required this.name,
  });

  @override
  State<ThankYouPage> createState() => _ThankYouPageState();
}

class _ThankYouPageState extends State<ThankYouPage> {
  @override
  void initState() {
    super.initState();
    sms();
  }

  void sms() async {
    await sendSms(
      number: widget.number,
      name: widget.name,
      courseName: widget.courseName,
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, _) {
         GoRouter.of(context).go('/');
      },

      child: Scaffold(
        backgroundColor: Colors.white,
        body: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 70),
              Lottie.asset("assests/lottie_image/check.json", width: 200),
              SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: AutoSizeText(
                  minFontSize: 14,
                  maxFontSize: 21,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  "Thank you for booking your 2-Day demo with Learn flutter!",
                  style: GoogleFonts.inter(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: AutoSizeText(
                  minFontSize: 11,
                  maxFontSize: 16,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  "We have received your request successfully. Our team will contact you shortly.",
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                ),
              ),
              SizedBox(height: 30),
              SizedBox(
                height: 50,
                width: 300,

                child: ElevatedButton(
                  onPressed: () {
                    GoRouter.of(context).go('/');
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
                    "Go to Home Page",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

