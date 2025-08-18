import 'package:flutter/material.dart';

import 'package:whats_task/const.dart';
import 'package:whats_task/screens/chat%20deatails%20screen/views/chat_details_screen.dart';
import 'package:whats_task/screens/chats_screen/widgets/chats_details.dart';

class ChatsDetailsListView extends StatelessWidget {
  const ChatsDetailsListView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> chats = [
      {
        "name": "Ali",
        "lastMessage": "Hey, what's up?",
        "time": "Yesterday",
        "unreadCount": 2,
        "image": "assets/images/R.jfif",
        "colorTime": kprimaryColor,
      },
      {
        "name": "Sara",
        "lastMessage": "Let's meet tomorrow!",
        "time": "12:30 AM",
        "unreadCount": 0,
        "image": "assets/images/women2.jpg",
        "colorTime": Colors.grey,
        'colorCheck': Color(0xff6a6c6b),
      },
      {
        "name": "Ahmed",
        "lastMessage": "Are you okay ?",
        "time": "Yesterday",
        "unreadCount": 0,
        "image": "assets/images/men2.jpg",
        "colorTime": Colors.grey,
        "colorCheck": const Color.fromARGB(255, 47, 33, 243),
      },
      {
        "name": "Omar",
        "lastMessage": "Check this out 😎",
        "time": "10:15 PM",
        "unreadCount": 4,
        "image": "assets/images/men3.png",
        "colorTime": kprimaryColor,
      },
      {
        "name": "Mona",
        "lastMessage": "See you soon 💕",
        "time": "Monday",
        "unreadCount": 1,
        "image": "assets/images/15875.jpg",
        "colorTime": kprimaryColor,
      },
    ];

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder:
          (c, i) => GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                PageRouteBuilder(
                  transitionDuration: const Duration(milliseconds: 300),
                  reverseTransitionDuration: const Duration(milliseconds: 200),
                  pageBuilder:
                      (context, animation, secondaryAnimation) =>
                          ChatDetailsScreen(),
                  transitionsBuilder: (
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ) {
                    const begin = Offset(1.0, 0.0);
                    const end = Offset.zero;
                    const curve = Curves.easeInOut;

                    var tween = Tween(
                      begin: begin,
                      end: end,
                    ).chain(CurveTween(curve: curve));
                    var offsetAnimation = animation.drive(tween);

                    return SlideTransition(
                      position: offsetAnimation,
                      child: child,
                    );
                  },
                ),
              );
            },
            child: ChatsDetails(
              name: chats[i]["name"],
              lastMessage: chats[i]["lastMessage"],
              time: chats[i]["time"],
              unreadCount: chats[i]["unreadCount"],
              image: chats[i]["image"],
              colorTime: chats[i]['colorTime'],
              colorCheck: chats[i]['colorCheck'],
            ),
          ),
      separatorBuilder: (c, i) => const Divider(indent: 64, thickness: 0.1),
      itemCount: chats.length,
    );
  }
}
