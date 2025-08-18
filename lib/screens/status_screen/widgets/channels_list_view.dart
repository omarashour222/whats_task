import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:whats_task/const.dart';
import 'package:whats_task/screens/status_screen/widgets/channels.dart';

class ChannelsListView extends StatelessWidget {
  ChannelsListView({super.key});
  final List<Map<String, dynamic>> chats = [
    {
      "name": "Job Hunters",
      "lastMessage":
          "http://www.linkdin.com/post.wkfgiwfkwjelwhdouwgeifugwqiegfwdcyfwufcuwygf",
      "time": "Yesterday",
      "unreadCount": 2,
      "image": "assets/images/job hunters.jfif",
      "colorTime": kprimaryColor,
    },
    {
      "name": "Flutter Developer",
      "lastMessage":
          "http://www.linkdin.com/post.wkfgiwfkwjelwhdouwgeifugwqiegfwdcyfwufcuwygf",
      "time": "12:30 AM",
      "unreadCount": 3,
      "image": "assets/images/fluttericon.png",
      "colorTime": kprimaryColor,
    },
    {
      "name": "Job Hunters",
      "lastMessage":
          "http://www.linkdin.com/post.wkfgiwfkwjelwhdouwgeifugwqiegfwdcyfwufcuwygf",
      "time": "Yesterday",
      "unreadCount": 5,
      "image": "assets/images/job hunters.jfif",
      "colorTime": kprimaryColor,
    },
    {
      "name": "Flutter Developer",
      "lastMessage":
          "http://www.linkdin.com/post.wkfgiwfkwjelwhdouwgeifugwqiegfwdcyfwufcuwygf",
      "time": "12:30 AM",
      "unreadCount": 10,
      "image": "assets/images/fluttericon.png",
      "colorTime": kprimaryColor,
    },
    {
      "name": "Job Hunters",
      "lastMessage":
          "http://www.linkdin.com/post.wkfgiwfkwjelwhdouwgeifugwqiegfwdcyfwufcuwygf",
      "time": "Yesterday",
      "unreadCount": 2,
      "image": "assets/images/job hunters.jfif",
      "colorTime": kprimaryColor,
    },
    {
      "name": "Flutter Developer",
      "lastMessage":
          "http://www.linkdin.com/post.wkfgiwfkwjelwhdouwgeifugwqiegfwdcyfwufcuwygf",
      "time": "12:30 AM",
      "unreadCount": 3,
      "image": "assets/images/fluttericon.png",
      "colorTime": kprimaryColor,
    },
  ];
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder:
          (c, i) => Channels(
            name: chats[i]["name"],
            lastMessage: chats[i]["lastMessage"],
            time: chats[i]["time"],
            unreadCount: chats[i]["unreadCount"],
            image: chats[i]["image"],
            colorTime: chats[i]['colorTime'],
            colorCheck: chats[i]['colorCheck'],
          ),
      separatorBuilder: (c, i) => const Divider(indent: 64, thickness: 0.1),
      itemCount: chats.length,
    );
  }
}
