import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:simple_icons/simple_icons.dart';
import 'package:website_new_version/web_section/milestone_section.dart';

import 'form_demo_class.dart';


class BottomSheetChild extends StatelessWidget {
  final int index;
  BottomSheetChild({super.key, required this.index});
  final List<Map<String, dynamic>> dataOfCourseWise = [
    {
      // flutter container,
      "IconData": SimpleIcons.flutter,
      "Color": Colors.blue,
      "containerColor": Colors.black12,

      // 2nd part of data
      "courseName": "Full Course",
      "courseFees": "₹15,000",
      "Mode": "Online",
      "Live Session": "90+ hours",
      "Projects": "10+",
      "Duration": "14 Weeks ",
      "fullDuration": "2 Weeks",
      "requirement": "No Requirement",

      // 3rd part of data
      "milestone": [
        {
          "milestoneName": "MileStone 1",
          "milestoneIntroduction": "- Flutter & Dart Basics",
          "topicsCovered":
              "Variables, Data Types , functions & Conditions , Loops , Lists , Maps , Oops , Flutter widgets etc.",
        },
        {
          "milestoneName": "MileStone 2",
          "milestoneIntroduction": "- Layouts and Navigation",
          "topicsCovered":
              "Advanced Flutter Widgets (List view , Grid view) , Custom Widgets , Navigation , Named Routes, Passing Data between screens",
        },
        {
          "milestoneName": "MileStone 3",
          "milestoneIntroduction":
              "- offline Data Storage in Flutter and Animation",
          "topicsCovered":
              "Shared Preferences,  Sqflite, Animation : Implicit Animation , Tween Animation , Hero Animation",
        },
        {
          "milestoneName": "MileStone 4",
          "milestoneIntroduction": "- State Management & Theming",
          "topicsCovered":
              "Set State ,  Provider ,  Cubit, Bloc , ThemeData , Dark/light theme Toggle",
        },
        {
          "milestoneName": "MileStone 5",
          "milestoneIntroduction": "- Firebase Integration",
          "topicsCovered":
              "Connect Flutter with firebase , Firebase Auth  , Firebase Firestore , Storage , Realtime updates, Firebase Notification ",
        },
        {
          "milestoneName": "MileStone 6",
          "milestoneIntroduction": "-  Final Touches",
          "topicsCovered":
              "Build Apk  , Publish in Play store , Firebase Hosting (for web),",
        },
        {
          "milestoneName": "MileStone 7",
          "milestoneIntroduction": "-  Extra Bonus",
          "topicsCovered":
              "Api Calling, Error Handling, Folder Structure , Payment Integration",
        },
      ],
    },

    // 2nd dart Container
    {
      // flutter container,
      "IconData": SimpleIcons.dart,
      "Color": Colors.blue,
      "containerColor": Colors.black12,

      // 2nd part of data
      "courseName": "Dart Course",
      "courseFees": "₹5,000",
      "Mode": "Online",
      "Duration": "5 Weeks",
      "Live Session": "35+ hours",
      "Projects": "10+",
      "fullDuration": "1 Week",
      "requirement": "No Requirement",

      // 3rd part of data
      "milestone": [
        {
          "milestoneName": "MileStone 1",
          "milestoneIntroduction": "- Dart Basics",
          "topicsCovered":
              "Introduction to dart , Dart pad , Variables , Data Types , Operators",
        },
        {
          "milestoneName": "MileStone 2",
          "milestoneIntroduction": "- Control Flow & Functions ",
          "topicsCovered":
              " if-else , Loops ,  Functions & Parameters ,Arrow Functions , Optional Parameters",
        },
        {
          "milestoneName": "MileStone 3",
          "milestoneIntroduction": "- Collections",
          "topicsCovered": "Lists, Sets, Maps, Collection Methods",
        },
        {
          "milestoneName": "MileStone 4",
          "milestoneIntroduction": "- OOps in Dart",
          "topicsCovered":
              "Classes,  Objects,  Constructors,Inheritance ,Mixins, Abstract Classes , Getters , Setters ",
        },
        {
          "milestoneName": "MileStone 5",
          "milestoneIntroduction": "- Advanced Concepts",
          "topicsCovered":
              "Null Safety , Error Handling , Future , async/await ",
        },
      ],
    },
    // 3rd firebase Container
    {
      // firebase container,
      "IconData": SimpleIcons.firebase,
      "Color": Colors.orangeAccent,
      "containerColor": Colors.black12,

      // 2nd part of data
      "courseName": "Firebase Course",
      "courseFees": "₹7,000",
      "Mode": "Online",
      "Live Session": "42+ hours",
      "Projects": "10+",
      "fullDuration": "1 Week",
      "Duration": "6 Weeks",
      "requirement": "Basics knowledge of Flutter",

      // 3rd part of data
      "milestone": [
        {
          "milestoneName": "MileStone 1",
          "milestoneIntroduction": "- introduction to firebase & Flutter Setup",
          "topicsCovered":
              "firebase , Firebase products overview , Use cases with Flutter , firebase_core and initialization",
        },
        {
          "milestoneName": "MileStone 2",
          "milestoneIntroduction": "-  Firebase Authentication",
          "topicsCovered":
              "Email/Password sign-up & login , Password reset  , Phone Auth",
        },
        {
          "milestoneName": "MileStone 3",
          "milestoneIntroduction": "- Firestore Database",
          "topicsCovered":
              "What is Cloud Firestore , Reading & Writing Data , Real-time updates , Collections & documents , Security rules basics",
        },
        {
          "milestoneName": "MileStone 4",
          "milestoneIntroduction": "- Firebase Storage",
          "topicsCovered": "Uploading images , videos etc.",
        },
        {
          "milestoneName": "MileStone 5",
          "milestoneIntroduction": "- Firebase Notifications",
          "topicsCovered":
              "What is FCM,  notification from Firebase Console , Handling notification in flutter , firebase_messaging package ,  ",
        },
        {
          "milestoneName": "MileStone 6",
          "milestoneIntroduction": "-  Cloud Functions",
          "topicsCovered":
              "introduction to cloud Functions , Trigger on Firestore events , schedule Functions ",
        },
      ],
    },
  ];
  @override
  Widget build(BuildContext context) {

    return LayoutBuilder(
      builder: (BuildContext context, constraints) {
        double width = constraints.maxWidth;

        return Stack(
          alignment: Alignment.topCenter,
          children: [
            SingleChildScrollView(
              child: Column(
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

                  // responsive isko kre ab
                  Container(
                    height: 10,
                    width: width * 0.111,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  SizedBox(height: 10),

                  // ist work okay done h
                  Container(
                    height: 100,
                    width: width * 0.2232,
                    decoration: BoxDecoration(
                      color: dataOfCourseWise[index]["containerColor"],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Icon(
                          dataOfCourseWise[index]["IconData"],
                          color: dataOfCourseWise[index]["Color"],
                          size: 50,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 10),
                  // yhe specification ho gya h
                  AutoSizeText(
                    maxLines: 1,
                    maxFontSize: 28,
                    minFontSize: 15,
                    stepGranularity: 1,
                    overflow: TextOverflow.ellipsis,
                    dataOfCourseWise[index]["courseName"] ?? "AShu",
                    style: GoogleFonts.inter(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),

                  // next bante h okay h done h nice h well h ek dum se
                  SizedBox(height: 20),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Container(
                      height: 70,
                      width: width,
                      decoration: BoxDecoration(
                        color: Color(0xffFFF5E6),
                        borderRadius: BorderRadius.circular(70 / 2),

                        border: Border.all(color: Colors.black, width: 2),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          durationDesign(
                            FontAwesomeIcons.clock,
                            "Duration",

                            dataOfCourseWise[index]["Duration"] ?? "AShu",
                            width,
                          ),

                          durationDesign(
                            FontAwesomeIcons.globe,
                            "Mode",
                            dataOfCourseWise[index]["Mode"] ?? "AShu",
                            width,
                          ),
                          durationDesign(
                            FontAwesomeIcons.video,
                            "Live",
                            dataOfCourseWise[index]["Live Session"] ?? "AShu",
                            width,
                          ),

                          durationDesign(
                            FontAwesomeIcons.folderOpen,
                            "Projects",
                            dataOfCourseWise[index]["Projects"] ?? "Ashu",
                            width,
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Color(0xffE4F6FF),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          height: 40,
                          child: Center(
                            child: Text(
                              "Requirement :  ${dataOfCourseWise[index]["requirement"]} ",
                              style: GoogleFonts.inter(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                            color: Color(0xffE4F6FF),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: Text(
                              "Course lanauage :  Hinglish",
                              style: GoogleFonts.inter(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  // yha next part h okay h baat yhe dine h bilkul ..
                  SizedBox(height: 10),
                  // yhe specification ho gya h
                  Text(
                    "Course Chapter ",
                    style: GoogleFonts.inter(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),

                  ListView.builder(
                    itemCount: dataOfCourseWise[index]["milestone"].length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, childindex) {
                      return Column(
                        children: [
                          MilestoneSection(
                            conatinerWidth: width,
                            courseDuration:
                                dataOfCourseWise[index]["fullDuration"],
                            milestoneIntroduction:
                                dataOfCourseWise[index]["milestone"][childindex]["milestoneIntroduction"] ?? //
                                "AShu",
                            milestoneName:
                                dataOfCourseWise[index]["milestone"][childindex]["milestoneName"] ??
                                "Ashu",
                            topicsCovered:
                                dataOfCourseWise[index]["milestone"][childindex]["topicsCovered"] ??
                                "Ashu",
                          ),
                          SizedBox(height: 30),
                        ],
                      );
                    },
                  ),
                  SizedBox(height: 100),
                ],
              ),
            ),

            // yha se nice h good h well done h
            Positioned(
              left: 0,
              right: 0,
              bottom: 10,

              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Container(
                  color: Colors.white,
                  height: 70,
                  width: double.infinity,

                  child: Center(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        showFormDemo(context , dataOfCourseWise[index]["courseName"]);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        foregroundColor: Colors.white,
                        minimumSize: Size(double.infinity, 50),
                      ),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          "Book Free Demo",
                          style: GoogleFonts.inter(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget durationDesign(
    IconData icon,
    String text1,
    String text2,
    double width,
  ) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: width * 0.20,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.grey, size: 15),
              SizedBox(width: width * 0.01),
              Flexible(
                child: AutoSizeText(
                  text1,
                  maxLines: 1,
                  minFontSize: 10,
                  maxFontSize: 16,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          width: width * 0.20,
          child: Center(
            child: AutoSizeText(
              text2,
              maxLines: 1,
              minFontSize: 10,
              overflow: TextOverflow.ellipsis,
              maxFontSize: 18,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

 