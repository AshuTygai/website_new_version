import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:website_new_version/web_section/form_page.dart';

class NavBarSection extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onCourseTap;
  const NavBarSection({super.key, this.onCourseTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 10,
      child: Container(
        height: preferredSize.height,
        width: double.infinity,
        color: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Row(
                    children: [
                      Icon(
                        FontAwesomeIcons.flutter,
                        color: Colors.blue,
                        size: (constraints.maxWidth * 0.035).clamp(15, 20),
                      ),

                      const SizedBox(width: 8),

                      Expanded(
                        child: AutoSizeText(
                          "Flutter Sikho",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          minFontSize: 10,
                          maxFontSize: 15,
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: Colors.black,
                          ),
                        ),
                      ),

                    ],
                  ),
                ),

                // Right: Buttons
                Expanded(
                  flex: 2,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        flex: 1,
                        child: textButton("Courses", onCourseTap),
                      ),
                      Expanded(
                        flex: 1,
                        child: textButton("Contact", () {
                          contactFormPopUP(context: context);
                        }),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget textButton(String text, VoidCallback? onPressed) {
    return TextButton(
      onPressed: onPressed,
      child: FittedBox(
        child: Text(
          text,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,

          style: GoogleFonts.inter(
            fontWeight: FontWeight.bold,
            fontSize: 14, // default size
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}

