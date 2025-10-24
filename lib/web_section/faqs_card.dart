import 'package:flutter/material.dart';

class FaqsCard extends StatefulWidget {
  final String headText;
  final String bodyText;
  const FaqsCard({super.key, required this.headText, required this.bodyText});

  @override
  State<FaqsCard> createState() => _FaqsCardState();
}

class _FaqsCardState extends State<FaqsCard> {
  bool customIcon = false;

  @override
  Widget build(BuildContext context) {
    return
         Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Card(
            elevation: 10,
            child: Theme(
              data: Theme.of(
                context,
              ).copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                title: Text(widget.headText),
                trailing:
                    customIcon
                        ? Icon(Icons.arrow_circle_up_rounded) //
                        : Icon(Icons.arrow_circle_down_outlined),
                onExpansionChanged: (expension) {
                  setState(() {
                    customIcon = expension;
                  });
                },

                children: [
                  Card(
                    color:  Colors.blue,
                    child: ListTile(
                      title: Text(
                        widget.bodyText,
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),


    );
  }
}
