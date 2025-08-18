import 'package:flutter/material.dart';
import 'package:whats_task/const.dart';

class ChatsDetails extends StatelessWidget {
  final String name;
  final String lastMessage;
  final String time;
  final int unreadCount;
  final String image;
  final Color? colorTime;
  final Color? colorCheck;
  const ChatsDetails({
    super.key,
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.unreadCount,
    required this.image,
    this.colorTime,
    this.colorCheck,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 27,
          backgroundImage: AssetImage(image),
          backgroundColor: Color(0xffb3b3b3),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Row(
              children: [
                if (unreadCount == 0)
                  Icon(Icons.done_all, size: 18, color: colorCheck),
                SizedBox(width: 5),
                Text(lastMessage),
              ],
            ),
          ],
        ),
        const Spacer(),
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(time, style: TextStyle(color: colorTime, fontSize: 15)),
            const SizedBox(height: 5),
            if (unreadCount > 0)
              CircleAvatar(
                backgroundColor: kprimaryColor,
                child: Text(
                  unreadCount.toString(),
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                ),
                radius: 10,
              ),
          ],
        ),
      ],
    );
  }
}
