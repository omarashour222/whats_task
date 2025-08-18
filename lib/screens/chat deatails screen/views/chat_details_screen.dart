import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ChatDetailsScreen extends StatefulWidget {
  const ChatDetailsScreen({super.key});

  @override
  State<ChatDetailsScreen> createState() => _ChatDetailsScreenState();
}

class _ChatDetailsScreenState extends State<ChatDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: const Color(0xffe9eadc),
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: const [
            CircleAvatar(
              radius: 17,
              backgroundImage: AssetImage('assets/images/R.jfif'),
            ),
            SizedBox(width: 10),
            Text('Ali', style: TextStyle(fontWeight: FontWeight.w400)),
          ],
        ),
        actions: const [
          Icon(Icons.video_camera_front_outlined, size: 30),
          SizedBox(width: 15),
          Icon(CupertinoIcons.phone),
          SizedBox(width: 18),
        ],
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/bg.jfif'),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 16,
                ),
                reverse: true,
                children: [
                  _buildMessageBubble(
                    message: "Hey, how are you doing?",
                    isMe: false,
                    time: "10:30 AM",
                  ),
                  const SizedBox(height: 8),

                  _buildMessageBubble(
                    message: "I'm good, thanks! How about you?",
                    isMe: true,
                    time: "10:32 AM",
                  ),
                  const SizedBox(height: 8),

                  _buildMessageBubble(
                    message:
                        "I'm doing well too. Are we still meeting tomorrow?",
                    isMe: false,
                    time: "10:33 AM",
                  ),
                  const SizedBox(height: 8),

                  _buildMessageBubble(
                    message: "Yes, at the coffee shop at 2 PM",
                    isMe: true,
                    time: "10:35 AM",
                    isSeen: true,
                  ),
                  const SizedBox(height: 8),

                  _buildDateSeparator("Today"),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.only(right: 8, left: 8, top: 8, bottom: 20),
        color: const Color(0xffe9eadc),
        child: SafeArea(
          child: Row(
            children: [
              const Icon(Icons.add, color: Colors.black, size: 30),
              const SizedBox(width: 8),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 35,
                          child: TextField(
                            onTapOutside: (event) {
                              FocusManager.instance.primaryFocus!.unfocus();
                            },
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: "Message",
                            ),
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.emoji_emotions_outlined,
                        color: Colors.black,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.camera_alt_outlined, color: Colors.black),
              const SizedBox(width: 12),
              const Icon(Icons.mic_none, color: Colors.black, size: 27),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMessageBubble({
    required String message,
    required bool isMe,
    required String time,
    bool isSeen = false,
  }) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        margin: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          color: isMe ? const Color(0xffdcf8c6) : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(8),
            topRight: const Radius.circular(8),
            bottomLeft: Radius.circular(isMe ? 8 : 0),
            bottomRight: Radius.circular(isMe ? 0 : 8),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(message, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  time,
                  style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                ),
                if (isMe) const SizedBox(width: 4),
                if (isMe)
                  Icon(
                    isSeen ? Icons.done_all : Icons.done,
                    size: 16,
                    color: isSeen ? Colors.blue : Colors.grey,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateSeparator(String date) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          date,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
