import 'package:flutter/material.dart';
import 'package:whats_task/const.dart';
import 'package:whats_task/screens/chats_screen/widgets/chats_details_list_view.dart';
import 'package:whats_task/screens/chats_screen/widgets/custom_search_text_field.dart';
import 'package:whats_task/screens/chats_screen/widgets/options_list_view.dart';

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: CircleAvatar(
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
        actions: [
          CircleAvatar(
            child: Icon(
              Icons.camera_alt,
              size: 20,
              color:
                  Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : Colors.black,
            ),
            radius: 15,
            backgroundColor:
                Theme.of(context).brightness == Brightness.dark
                    ? const Color(0xff222222)
                    : const Color(0xfff4f4f4),
          ),
          SizedBox(width: 10),
          CircleAvatar(
            child: Icon(Icons.add, size: 20, color: Colors.white),
            radius: 15,
            backgroundColor: kprimaryColor,
          ),
          SizedBox(width: 10),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Chats',
                style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              CustomSearchTextField(),
              SizedBox(height: 14),
              OptionsListView(),
              SizedBox(height: 20),
              ChatsDetailsListView(),
            ],
          ),
        ),
      ),
    );
  }
}
