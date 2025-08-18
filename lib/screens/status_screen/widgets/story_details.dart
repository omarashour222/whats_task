import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:whats_task/const.dart';

class StoryDetails extends StatelessWidget {
  const StoryDetails({
    super.key,
    required this.image,
    required this.story,
    required this.text,
  });
  final String image;
  final String story;
  final String text;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 170,
      width: 95,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(17),
        image: DecorationImage(image: AssetImage(story), fit: BoxFit.cover),
      ),
      child: Padding(
        padding: const EdgeInsets.only(
          top: 8.0,
          left: 8,
          bottom: 8,
          right: 7.5,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: kprimaryColor,
              child: CircleAvatar(
                radius: 17,
                backgroundImage: AssetImage(image),
              ),
            ),
            Spacer(),
            Text(
              text,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
