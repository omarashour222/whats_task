import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Stories extends StatelessWidget {
  const Stories({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 170,
      width: 95,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(17),
        color:
            Theme.of(context).brightness == Brightness.dark
                ? const Color(0xff222222)
                : const Color(0xfff4f4f4),
        border: Border.all(color: Colors.grey),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(height: 35),
            Stack(
              clipBehavior: Clip.none,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage('assets/images/men3.png'),
                ),
                Positioned(
                  bottom: 1,
                  right: -4,
                  child: CircleAvatar(
                    radius: 12,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 10,
                      backgroundColor: Colors.green,
                      child: Icon(Icons.add, size: 16, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
            Spacer(),
            Text('Add status', style: TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
