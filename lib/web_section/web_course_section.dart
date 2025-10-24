import 'package:flutter/material.dart';
import 'package:website_new_version/web_section/course_section.dart';


class WebCourseSection extends StatelessWidget {
  const WebCourseSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xffEFF0F0),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 40, // horizontal gap
            runSpacing: 20, // vertical gap when wrapped
            children: const [
              CourseSection(
                showWidgetFirst: true,
                totalcourseFees: "₹30,000",
                courseName: "Full Course",
                courseNameSubTittle: "All In one",
                courseFees: "₹15,000",
                courseFirstCreate: "Complete Dart",
                courseFourthCreate: "Complete State Management",
                courseSecondCreate: "Complete Flutter",
                courseSpecification: "Code a Complete App",
                courseSpecificationTittle: "From Scratch",
                courseThirdCreate: "Complete Firebase",
              ),
              CourseSection(
                showWidgetFirst: false,
                totalcourseFees: "₹10,000",
                courseName: " Dart Course",
                courseNameSubTittle: "Only for Dart language",
                courseFees: "₹5,000",
                courseFirstCreate: "Dart Fundamentals",
                courseFourthCreate: "Functions & Scope",
                courseSecondCreate: "Object-Oriented Programming",
                courseSpecification: "Master Dart Programming",
                courseSpecificationTittle: "Fast & Easy",
                courseThirdCreate: "Asynchronous Programming",
              ),
              CourseSection(
                showWidgetFirst: false,
                totalcourseFees: "₹14,000",
                courseName: "Firebase Course",
                courseNameSubTittle: "Firebase for Flutter",
                courseFees: "₹7,000",
                courseFirstCreate: "Firebase Setup with Flutter",
                courseFourthCreate: "Firebase Authentication",
                courseSecondCreate: "Firebase Storage",
                courseSpecification: "Firebase Integration ",
                courseSpecificationTittle: "From Setup to Deployment",
                courseThirdCreate: "Firebase Firestore",
              ),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
