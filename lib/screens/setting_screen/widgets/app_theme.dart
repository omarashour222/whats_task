import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:whats_task/theme_provider.dart';

Column appTheme(ThemeProvider themeProvider) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,

    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      SizedBox(height: 5),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Switch(
            value: themeProvider.themeMode == ThemeMode.dark,
            onChanged: (value) {
              themeProvider.toggleTheme();
            },
          ),
        ],
      ),
    ],
  );
}
