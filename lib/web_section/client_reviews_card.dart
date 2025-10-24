import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ClientReviewsCard extends StatelessWidget {
  final String reviews;
  final String reviewsName;
  final String reviewsPlaceName;

  const ClientReviewsCard({
    super.key,
    required this.reviews,
    required this.reviewsName,
    required this.reviewsPlaceName,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,

      children: [
        SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child:  SizedBox(

            height: 150,
            child: Center(
              child: Text(
                reviews,
                maxLines: 6,
                overflow: TextOverflow.ellipsis,
                softWrap: true,

                style: TextStyle(fontSize: 16, color: Colors.black),
              ),
            ),
          ),
        ),
        SizedBox(height: 20),

        AutoSizeText(
          reviewsName,
          minFontSize: 10,
          maxFontSize: 19,
          maxLines: 1,
          stepGranularity: 1,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.bold),
        ),

        AutoSizeText(
          reviewsPlaceName,
          minFontSize: 10,
          maxFontSize: 19,
          maxLines: 1,
          stepGranularity: 1,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.inter(fontSize: 17, color: Colors.grey),
        ),

        SizedBox(height: 20),
      ],
    );
  }
}
