import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

void contactFormPopUPNEXT({
  required BuildContext context,
  String name = "",
  String phoneNumber = "",
  String whatsAppNumber = "",
  String state = "",
  bool changeWork = false,
  String demoWhatsAppNumber = "",
  String courseName = "",
}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return Dialog(
        child: FormPage(
          name: name,
          phoneNumber: phoneNumber,
          whatsAppNumber: whatsAppNumber,
          state: state,
          courseName: courseName,
          changeWork: changeWork,
          demoWhatsAppNumber: demoWhatsAppNumber,
        ),
      );
    },
  );
}

class FormPage extends StatefulWidget {
  final String name;
  final String phoneNumber;
  final String whatsAppNumber;
  final String state;
  final String demoWhatsAppNumber;
  final String courseName;
  final bool changeWork;
  const FormPage({
    super.key,
    required this.name,
    required this.state,
    required this.whatsAppNumber,
    required this.phoneNumber,
    required this.changeWork,
    required this.courseName,
    required this.demoWhatsAppNumber,
  });

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  String status = "";
  String subStatus = "";
  Color statusColor = Colors.black;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    widget.changeWork == false ? placeBet() : demoSendVideo();
  }

  @override
  Widget build(BuildContext context) {
    final Orientation orientation = MediaQuery.of(context).orientation;

    return orientation == Orientation.portrait
        ? poraittiWidget(context)
        : landscapedesign(context);
  }

  Widget poraittiWidget(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 400,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),

      child:
          isLoading == true
              ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Lottie.asset(
                    "assests/lottie_image/processing.json",

                    fit: BoxFit.cover,
                    height: 150,
                    width: 250,
                  ),

                  // yha
                  Text(
                    "Processing",
                    style: GoogleFonts.inter(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              )
              :
              // yha
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      status,
                      style: GoogleFonts.inter(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: statusColor,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      subStatus,
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
    );
  }

  Widget landscapedesign(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.5,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),

      child:
          isLoading == true
              ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Lottie.asset(
                    "assests/lottie_image/processing.json",
                    fit: BoxFit.cover,
                    height: 200,
                    width: 300,
                  ),
                  Text(
                    "Processing",
                    style: GoogleFonts.inter(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              )
              : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      status,
                      style: GoogleFonts.inter(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: statusColor,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      subStatus,
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
    );
  }

  void placeBet() async {
    // step 1 . check internet connection

    var connectivityResult = await Connectivity().checkConnectivity();

    if (connectivityResult.first == ConnectivityResult.none) {
      setState(() {
        status = "No internet";
        statusColor = Colors.red;
        isLoading = false;
      });

      await Future.delayed(const Duration(seconds: 3));
      if (mounted) {
        Navigator.of(context).pop(); // Dialog close after error
      }
      return;
    }

    try {
      // yha data add krna h sahi h
      FirebaseFirestore firestore = FirebaseFirestore.instance;

      await firestore.collection("contactDetails").add({
        "name": widget.name,
        "phoneNumber": widget.phoneNumber,
        "whatsAppNumber": widget.whatsAppNumber,
        "state": widget.state,
      });

      setState(() {
        status = "  ✅ Thanks ";
        subStatus =
            "We have received your request. Our Team will contact you shortly";
        statusColor = Colors.green;
        isLoading = false;
      });

      await Future.delayed(const Duration(seconds: 2));
      if (mounted) {
        Navigator.of(context).pop();
      }
      return;
    } catch (e) {
      setState(() {
        status = "Failed ❌";
        subStatus = "$e";
        statusColor = Colors.red;
        isLoading = false;
      });

      await Future.delayed(const Duration(seconds: 3));
      if (mounted) {
        Navigator.of(context).pop(); // Dialog close after error
      }
    }
  }

  // ek method aur
  void demoSendVideo() async {
    // step 1 . check internet connection

    var connectivityResult = await Connectivity().checkConnectivity();

    if (connectivityResult.first == ConnectivityResult.none) {
      setState(() {
        status = "No internet";
        statusColor = Colors.red;
        isLoading = false;
      });

      await Future.delayed(const Duration(seconds: 3));
      if (mounted) {
        Navigator.of(context).pop(); // Dialog close after error
      }
      return;
    }

    try {
      // yha data add krna h sahi h
      FirebaseFirestore firestore = FirebaseFirestore.instance;

      await firestore.collection("demoVideoSendNumber").add({
        "whatsAppNumber": widget.demoWhatsAppNumber,
        "courseName": widget.courseName,
      });

      setState(() {
        status = "  ✅ Thanks ";
        subStatus =
            "We will send the demo video soon on your WhatsApp. Two day free demo class is also included date will be shared on WhatsApp.";
        statusColor = Colors.green;
        isLoading = false;
      });

      await Future.delayed(const Duration(seconds: 4));
      if (mounted) {
        Navigator.of(context).pop();
      }
      return;
    } catch (e) {
      setState(() {
        status = "Failed ❌";
        subStatus = "$e";
        statusColor = Colors.red;
        isLoading = false;
      });

      await Future.delayed(const Duration(seconds: 3));
      if (mounted) {
        Navigator.of(context).pop(); // Dialog close after error
      }
    }
  }
}


