import 'package:flutter/material.dart';
import 'package:website_new_version/web_section/faqs_card.dart';


class FaqsSection extends StatelessWidget {
  const FaqsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,

      child: Column(
        children: [
          FaqsCard(
            headText: "Yeh course kis language mein hai?",
            bodyText:
                "Course Hinglish (Hindi + English mix) mein hoga. taaki beginners ko esaily samajh aaye.",
          ),

          SizedBox(height: 10),
          FaqsCard(
            headText: "AI Fast Flutter devlopment m Kyo Important ?",
            bodyText:
                "Inn course mein bhi aapko AI tools ka smart use sikhaya jaayega real examples ke through.",
          ),
          SizedBox(height: 10),
          FaqsCard(
            headText: "Kya EMI available hai har course ke liye?",

            bodyText:
                "Haan, sabhi courses ke liye EMI facility available hai. Hum flexible payment options provide karte hain taaki aap apni learning continue rakh saken bina financial pressure ke.",
          ),
          SizedBox(height: 10),
          FaqsCard(
            headText: " Agar course pasand nahi aaya toh refund milega?",

            bodyText:
                "Haan, aapko 15 din ke andar refund mil sakta hai. Hum chahte hain ki aap satisfied ho",
          ),
          SizedBox(height: 10),
          FaqsCard(
            headText: "Kya classes live hongi?",

            bodyText:
                "Haan, classes live hongi. Saath hi aapke doubts clear karne ke liye regular doubt-clearing sessions bhi honge.",
          ),
          SizedBox(height: 30),
        ],
      ),
    );
  }
}
