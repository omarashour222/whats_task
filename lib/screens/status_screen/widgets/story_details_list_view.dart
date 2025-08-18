import 'package:flutter/material.dart';
import 'package:whats_task/screens/status_screen/widgets/story_details.dart';

class StoryDetailsListView extends StatelessWidget {
  StoryDetailsListView({super.key});
  final List<Map<String, dynamic>> story = [
    {
      "text": "Omar Ashour",
      "story": 'assets/images/story.jpg',
      "image": 'assets/images/men3.png',
    },
    {
      "text": "amr Osama mut",
      "story": 'assets/images/story2.jpg',
      "image": 'assets/images/men3.png',
    },
    {
      "text": "ibrahim",
      "story": 'assets/images/story3.jpg',
      "image": 'assets/images/men2.jpg',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        story.length,
        (i) => Padding(
          padding: const EdgeInsets.only(right: 5),
          child: StoryDetails(
            image: story[i]['image'],
            story: story[i]['story'],
            text: story[i]['text'],
          ),
        ),
      ),
    );
  }
}
