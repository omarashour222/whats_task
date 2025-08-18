import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CustomUpdateSearchTextField extends StatelessWidget {
  const CustomUpdateSearchTextField({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: TextFormField(
        onTapOutside: (event) {
          FocusManager.instance.primaryFocus!.unfocus();
        },
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.search, color: Colors.grey),
          hintText: 'Search',
          hintStyle: TextStyle(color: Color(0xff6c6c6c)),
          contentPadding: const EdgeInsets.symmetric(vertical: 9),
          fillColor:
              Theme.of(context).brightness == Brightness.dark
                  ? const Color(0xff222222)
                  : const Color(0xfff4f4f4),
          filled: true,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
