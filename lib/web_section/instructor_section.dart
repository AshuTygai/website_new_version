import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';


import 'package:url_launcher/url_launcher.dart';

class InstructorSection extends StatelessWidget {
  const InstructorSection({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Container(
      color: const Color(0xffEFF0F0),
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          SizedBox(height: 50),
          Text(
            "Instructor",
            style: GoogleFonts.inter(fontSize: 25, fontWeight: FontWeight.bold),
          ),

          Container(
            height: 100,
            width: 200,

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey, width: 2.0),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                "assests/images/instructor.jpg",
                fit: BoxFit.cover,
              ),
            ),
          ),

          Text(
            "Ashu tyagi",
            style: GoogleFonts.ibmPlexSans(
              fontSize: 25,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Text(
              "Lead Flutter Instructor with 4+ years of experience.Passionate about teaching and helping others succed.",
              style: GoogleFonts.urbanist(fontSize: 17, color: Colors.black),
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Text(
              "Got questions? Message me directly on WhatsApp!",
              style: GoogleFonts.ibmPlexSans(
                fontSize: 17,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          SizedBox(height: 10),
          SizedBox(
            height: 40,
            width: (width * 0.66).clamp(150, 300),
            child: ElevatedButton(
              onPressed: () async {
                final phone = "918221859558";
                final message = Uri.encodeComponent(
                  "Hi Ashu Tyagi, I have a question about your Flutter course.",
                );
                final url = "https://wa.me/$phone?text=$message";
                if (await canLaunchUrl(Uri.parse(url))) {
                  await launchUrl(
                    Uri.parse(url),
                    mode: LaunchMode.externalApplication,
                  );
                } else {
                  throw "Could not launch $url";
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      FontAwesomeIcons.whatsapp,
                      color: Colors.white,
                      size: 24,
                    ),
                    SizedBox(width: 5),
                    Text(
                      "Message on WhatsApp",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 50),
        ],
      ),
    );
  }
}

