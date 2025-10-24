import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import 'client_reviews_card.dart';

class ClientReviews extends StatefulWidget {
  const ClientReviews({super.key});

  @override
  State<ClientReviews> createState() => _ClientReviewsState();
}

class _ClientReviewsState extends State<ClientReviews> {
  final List<Map<String, String>> reviews = [
    {
      'name': "Sneha Patel",
      'review':
          ' "I found the flutter course to be very well-structured and beginner-friendly.Every topic was explained in detail, especially widgets and state management . The way animations and navigation were covered really took my understanding of app development to the next level. After completing the course. i was able to build my first fully functional app."',
      "Place": "GandhiNagar,Gujarat",
    },
    {
      'name': 'Nitish Rathi',
      'review':
          ' "I was completely new to programming. but the dart course helped me learn everything from basics to advanced concepts. The object-oriented programming and asynchronous topics were taught with clear examples. I finally understood functions, loops and null safety properly through this course"',
      "Place": "Kanpur,UttarPardesh",
    },
    {
      'name': 'Jogi Raj',
      'review':
          ' "Best Flutter course ever! , Very helpful and detailed.Excellent for beginners." ',
      "Place": "Ludhiana,Punjab",
    },
    {
      'name': 'Rohit Sharma',
      'review':
          ' " The Firebase course gave me hands on knowledge of real-time database and authencation. Everthing from setup to deployment was explained step by step. i found the Firestore integration and building a user login system extremely useful "',
      "Place": "Kangra,Himachal",
    },
    {
      'name': 'Pinki Rastogi',
      'review':
          ' " This course is excellent for beginners. I highly recommend going through the full course - it`s well-structured and incredibly helpful", ',
      "Place": "New Delhi, India",
    },
    {
      'name': 'Eva',
      'review': 'Interactive and fun!',
      "Place": "Guwahati, Assam",
    },
  ];

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return CarouselSlider.builder(
      itemCount: reviews.length,
      itemBuilder: (context, index, realIndex) {
        return buildImage(reviews[index], width);
      },
      options: CarouselOptions(
        height: 300,


        viewportFraction:
            width < 500
                ? 1
                : (width >= 500 && width < 800)
                ? 0.50
                : 0.33,
        autoPlay: true,

        autoPlayInterval: Duration(seconds: 2),
      ),
    );
  }

  Widget buildImage(Map<String, String> value, double width) {
    return Container(
      width: width > 400 && width < 800 ? 350 : 500,
      margin: EdgeInsets.symmetric(horizontal: 13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black, width: 2),
      ),
      child: ClientReviewsCard(
        reviewsName: value['name']!,
        reviews: value['review']!,
        reviewsPlaceName: value['Place']!,
      ),
    );
  }
}
