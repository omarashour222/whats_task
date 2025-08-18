import 'package:flutter/widgets.dart';
import 'package:whats_task/screens/status_screen/widgets/stories.dart';

class StoriesListView extends StatelessWidget {
  const StoriesListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 170,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (c, i) => Stories(),
        separatorBuilder: (c, i) => SizedBox(width: 8),
        itemCount: 10,
      ),
    );
  }
}
