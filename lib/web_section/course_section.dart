import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:website_new_version/web_section/show_bottom_sheet.dart';

class CourseSection extends StatelessWidget {
  final bool showWidgetFirst;
  final String courseName;
  final String courseNameSubTittle;
  final String courseFees;
  final String courseSpecification;
  final String courseSpecificationTittle;
  final String courseFirstCreate;
  final String courseSecondCreate;
  final String courseThirdCreate;
  final String courseFourthCreate;
  final String totalcourseFees;

  const CourseSection({
    super.key,
    required this.courseName,
    required this.showWidgetFirst,
    required this.courseNameSubTittle,
    required this.courseFees,
    required this.totalcourseFees,
    required this.courseFirstCreate,
    required this.courseFourthCreate,
    required this.courseSecondCreate,
    required this.courseSpecification,
    required this.courseSpecificationTittle,
    required this.courseThirdCreate,
  });

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final double height = MediaQuery.of(context).size.height;
    return Container(
      width: width <= 500 ? MediaQuery.of(context).size.width * 0.80 : 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            offset: Offset(3, 4),
            blurRadius: 5,
            color: Colors.grey.shade300,
          ),
          BoxShadow(
            offset: Offset(-3, -4),
            blurRadius: 5,
            color: Colors.grey.shade300,
          ),
        ],
      ),
      child: Column(
        children: [
          // 1st widget
          showWidgetFirst == true
              ? Align(
                alignment: Alignment.topRight,
                child: Container(
                  height: 30,
                  width: 120,
                  decoration: BoxDecoration(
                    color: Colors.orangeAccent,

                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(10),
                      // bottomRight: Radius.circular(10),
                    ),
                  ),
                  child: Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        "  Popular ",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              )
              : SizedBox(
                height: 30,
                width: MediaQuery.of(context).size.width * 0.2678,
              ),
          // yhe widget kab dikhana h kab nhi ..
          SizedBox(height: 30),
          text1(courseName),
          AutoSizeText(
            courseNameSubTittle,
            maxLines: 1,
            minFontSize: 14,
            maxFontSize: 20,
            overflow: TextOverflow.ellipsis,
            stepGranularity: 1,

            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
          SizedBox(height: 20),
          text1(courseFees),

          text1(
            totalcourseFees,
            fontSize: 19,
            color: Colors.grey,
            textDecoration: TextDecoration.lineThrough,
          ),

          SizedBox(height: 20),
          AutoSizeText(
            courseSpecification,
            maxLines: 1,
            minFontSize: 14,
            maxFontSize: 20,
            overflow: TextOverflow.ellipsis,
            stepGranularity: 1,
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
          AutoSizeText(
            maxLines: 1,
            minFontSize: 14,
            maxFontSize: 20,
            overflow: TextOverflow.ellipsis,
            stepGranularity: 1,
            courseSpecificationTittle,
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),

          SizedBox(height: 50),
          text2(courseFirstCreate, width),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Divider(),
          ),

          text2(courseSecondCreate, width),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Divider(),
          ),
          text2(courseThirdCreate, width),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Divider(),
          ),

          text2(courseFourthCreate, width),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Divider(),
          ),
          SizedBox(height: 30),
          buyNowButton(context, width),
          SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget text1(
    String text, {
    TextDecoration textDecoration = TextDecoration.none,
    double fontSize = 27,
    Color color = Colors.black,
  }) {
    return AutoSizeText(
      text,
      minFontSize: 14,
      maxFontSize: 30,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      stepGranularity: 1,
      style: GoogleFonts.inter(
        fontWeight: FontWeight.bold,
        fontSize: fontSize,
        color: color,

        decoration: textDecoration,
      ),
    );
  }

  Widget text2(String text, double width) {
    return SizedBox(
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.check,
            color: Colors.green,
            size: (width * 0.020).clamp(12, 18),
          ),
          SizedBox(width: 3),
          Flexible(
            child: AutoSizeText(
              maxLines: 1,
              minFontSize: 12,
              maxFontSize: 20,
              overflow: TextOverflow.ellipsis,
              stepGranularity: 1,
              text,
              style: TextStyle(fontSize: 17, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }

  Widget buyNowButton(BuildContext context, double width) {
    return ElevatedButton(
      onPressed: () {
        int selectedIndex = 0;
        if (totalcourseFees == "₹30,000") {
          selectedIndex = 0;
        } else if (totalcourseFees == "₹10,000") {
          selectedIndex = 1;
        } else if (totalcourseFees == "₹14,000") {
          selectedIndex = 2;
        }
        showModalBottomSheet(
          isScrollControlled: true,
          context: context,
          builder: (context) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.87,
              width: MediaQuery.of(context).size.width,

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: BottomSheetChild(index: selectedIndex),
            );
          },
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        foregroundColor: Colors.white,
        minimumSize: Size((width * 0.50).clamp(130, 300), 45),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          "Buy Now",
          style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

 