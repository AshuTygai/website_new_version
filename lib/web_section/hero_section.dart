import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:website_new_version/web_section/client_reviews.dart';
import 'package:website_new_version/web_section/demo_section.dart';
import 'package:website_new_version/web_section/faqs_section.dart';
import 'package:website_new_version/web_section/instructor_section.dart';
import 'package:website_new_version/web_section/nav_bar_section.dart';
import 'package:website_new_version/web_section/web_course_section.dart';

import 'first_section.dart';
import 'footter_part_section.dart';

class LaptopHeroSection extends StatelessWidget {
  LaptopHeroSection({super.key});

  final GlobalKey courseSectionKey = GlobalKey();

  final GlobalKey faqsKey = GlobalKey();

  final GlobalKey demoKey = GlobalKey();

  // Section title builder
  Widget buildSectionTitle(String title) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Center(
        child: AutoSizeText(
          title,
          maxLines: 1,
          maxFontSize: 33,
          minFontSize: 23,
          overflow: TextOverflow.ellipsis,
          stepGranularity: 1,
          style: GoogleFonts.inter(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: NavBarSection(
          onCourseTap: () {
            // No more null! Scroll will always work
            Scrollable.ensureVisible(
              courseSectionKey.currentContext!,
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
            );
          },
        ),
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Container(color: Colors.white, child: AssetImageLoader()),
            ),

            SliverToBoxAdapter(
              child: Container(
                width: double.infinity,
                color: const Color(0xffEFF0F0),
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Center(
                  child: AutoSizeText(
                    "Our Course",
                    maxLines: 1,
                    maxFontSize: 33,
                    minFontSize: 23,
                    overflow: TextOverflow.ellipsis,
                    stepGranularity: 1,
                    style: GoogleFonts.inter(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),

            // 🟢 This will scroll without null!
            SliverToBoxAdapter(child: WebCourseSection(key: courseSectionKey)),

            SliverToBoxAdapter(child: buildSectionTitle("Students Reviews")),
            SliverToBoxAdapter(child: ClientReviews()),

            SliverToBoxAdapter(child: InstructorSection()),

            SliverToBoxAdapter(key: faqsKey, child: buildSectionTitle("FAQs")),
            SliverToBoxAdapter(child: FaqsSection()),

            // yha use krna h muje okay h yhe baat ha aisa hi h nice h doen h well done h bikul perfect h
            SliverToBoxAdapter(child: DemoSection(key: demoKey)),

            SliverToBoxAdapter(
              child: FootterPartSection(
                courseKey: courseSectionKey,
                faqsKey: faqsKey,
                demoKey: demoKey,
              ),
            ),
          ],
        ),
        floatingActionButton: Align(
          alignment: Alignment.centerRight,
          child: FloatingActionButton(
            onPressed: () async {
              final phone = "919050997277";
              final message = Uri.encodeComponent(
                "Hi Flutter Sikho team, I have a question about your Flutter course.",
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
            backgroundColor: Colors.green,
            elevation: 10,
            tooltip: "WhatsApp",
            child: const Icon(
              FontAwesomeIcons.whatsapp,
              size: 30,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

 