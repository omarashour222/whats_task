import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:whats_task/screens/status_screen/widgets/channels_list_view.dart';
import 'package:whats_task/screens/status_screen/widgets/custom_update_search_text_field.dart';
import 'package:whats_task/screens/status_screen/widgets/stories.dart';
import 'package:whats_task/screens/status_screen/widgets/story_details_list_view.dart';

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 50,
        title: Padding(
          padding: const EdgeInsets.only(top: 20.0),
          child: CircleAvatar(
            radius: 15,
            child: Icon(
              Icons.more_horiz,
              color:
                  Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : Colors.black,
            ),
            backgroundColor:
                Theme.of(context).brightness == Brightness.dark
                    ? const Color(0xff222222)
                    : const Color(0xfff4f4f4),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Updates',
                style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              const CustomUpdateSearchTextField(),
              const SizedBox(height: 30),
              Row(
                children: [
                  const Text(
                    'Status',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  const Spacer(),
                  CircleAvatar(
                    radius: 15,
                    backgroundColor:
                        Theme.of(context).brightness == Brightness.dark
                            ? const Color(0xff222222)
                            : const Color(0xfff4f4f4),
                    child: Icon(
                      CupertinoIcons.camera_fill,
                      color:
                          Theme.of(context).brightness == Brightness.dark
                              ? Colors.white
                              : Colors.black,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 13),
                  CircleAvatar(
                    radius: 15,
                    backgroundColor:
                        Theme.of(context).brightness == Brightness.dark
                            ? const Color(0xff222222)
                            : const Color(0xfff4f4f4),
                    child: Icon(
                      Icons.edit,
                      color:
                          Theme.of(context).brightness == Brightness.dark
                              ? Colors.white
                              : Colors.black,
                      size: 20,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              SizedBox(
                height: 170,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Stories(),
                    SizedBox(width: 5),
                    StoryDetailsListView(),
                  ],
                ),
              ),
              SizedBox(height: 30),
              Row(
                children: [
                  Text(
                    'Channels',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  Spacer(),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color:
                          Theme.of(context).brightness == Brightness.dark
                              ? const Color(0xff222222)
                              : const Color(0xfff4f4f4),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 13,
                        vertical: 5,
                      ),
                      child: Center(
                        child: Text(
                          'Explore',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              ChannelsListView(),
            ],
          ),
        ),
      ),
    );
  }
}
