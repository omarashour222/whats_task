import 'package:flutter/material.dart';

class Options extends StatelessWidget {
  final String? text;
  final Color bgColor;
  final Color textColor;
  final bool isIcon;

  const Options({
    super.key,
    this.text,
    required this.bgColor,
    required this.textColor,
    this.isIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(17),
        color: bgColor,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        child:
            isIcon
                ? const Icon(Icons.add, size: 18, color: Color(0xff6c6c6c))
                : Text(
                  text ?? "",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: textColor,
                  ),
                ),
      ),
    );
  }
}
