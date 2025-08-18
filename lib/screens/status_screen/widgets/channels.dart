import 'package:flutter/material.dart';
import 'package:whats_task/const.dart';

class Channels extends StatelessWidget {
  const Channels({
    super.key,
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.unreadCount,
    required this.image,
    this.colorTime,
    this.colorCheck,
  });

  final String name;
  final String lastMessage;
  final String time;
  final int unreadCount;
  final String image;
  final Color? colorTime;
  final Color? colorCheck;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 27,
          backgroundImage: AssetImage(image),
          backgroundColor: const Color(0xffb3b3b3),
        ),
        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Row(
                children: [
                  if (unreadCount == 0)
                    Icon(Icons.done_all, size: 18, color: colorCheck),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      lastMessage,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(time, style: TextStyle(color: colorTime, fontSize: 15)),
            const SizedBox(height: 5),
            if (unreadCount > 0)
              CircleAvatar(
                backgroundColor: kprimaryColor,
                radius: 10,
                child: Text(
                  unreadCount.toString(),
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
