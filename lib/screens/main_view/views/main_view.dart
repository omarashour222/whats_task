import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whats_task/screens/chats_screen/views/chats_screen.dart';
import 'package:whats_task/screens/setting_screen/views/setting_screen.dart';
import 'package:whats_task/screens/status_screen/views/status_screen.dart';

class MainViewController extends GetxController {
  var selectedIndex = 0.obs;

  void updateIndex(int index) {
    selectedIndex.value = index;
  }
}

class MainView extends StatelessWidget {
  MainView({Key? key}) : super(key: key);

  final MainViewController controller = Get.put(MainViewController());

  final List<Widget> screens = [
    StatusScreen(),
    Center(child: Text('Calls')),
    Center(child: Text('Communities')),
    ChatsScreen(),
    SettingScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Obx(
        () => SizedBox(
          height: 80,
          child: BottomNavigationBar(
            backgroundColor:
                Theme.of(context).brightness == Brightness.dark
                    ? const Color.fromARGB(97, 0, 0, 0)
                    : Color(0xfff4f4f4),
            selectedItemColor:
                Theme.of(context).brightness == Brightness.dark
                    ? Colors.white
                    : Colors.black,
            unselectedItemColor: const Color(0xFF92929D),
            unselectedLabelStyle: TextStyle(fontSize: 10),
            selectedLabelStyle: TextStyle(fontSize: 10),
            showSelectedLabels: true,
            showUnselectedLabels: true,
            currentIndex: controller.selectedIndex.value,
            type: BottomNavigationBarType.fixed,
            onTap: (index) {
              controller.updateIndex(index);
            },
            items: [
              // ✅ Updates (image asset changes when active)
              BottomNavigationBarItem(
                icon: Image.asset(
                  'assets/images/WhatsApp_Image_2025-08-17_at_8.21.35_PM-removebg-preview.png',
                  height: 35,
                  width: 35,
                ),
                activeIcon: Image.asset(
                  'assets/images/WhatsApp_Image_2025-08-17_at_8.27.18_PM-removebg-preview.png',
                  height: 35,
                  width: 35,
                ),
                label: 'Updates',
              ),

              // ✅ Calls (outline → fill)
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.phone, size: 30),

                activeIcon: Icon(CupertinoIcons.phone_fill, size: 30),
                label: 'Calls',
              ),

              // ✅ Communities (outline → filled group)
              BottomNavigationBarItem(
                icon: Icon(Icons.groups_outlined, size: 30),
                activeIcon: Icon(Icons.groups, size: 30),
                label: 'Communities',
              ),

              // ✅ Chats (outline → fill + badge optional)
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.chat_bubble_2, size: 30),
                activeIcon: Icon(CupertinoIcons.chat_bubble_2_fill, size: 30),
                label: 'Chats',
              ),

              // ✅ Settings (outline → filled + badge)
              BottomNavigationBarItem(
                icon: Stack(
                  children: [Icon(Icons.settings_outlined, size: 30)],
                ),
                activeIcon: Stack(
                  children: [
                    Icon(Icons.settings, size: 30),
                    // Positioned(
                    //   right: 0,
                    //   top: -2,
                    //   child: Container(
                    //     padding: EdgeInsets.all(4),
                    //     decoration: BoxDecoration(
                    //       color: Colors.green,
                    //       shape: BoxShape.circle,
                    //     ),
                    //     child: Text(
                    //       "1",
                    //       style: TextStyle(color: Colors.white, fontSize: 10),
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
                label: 'Settings',
              ),
            ],
          ),
        ),
      ),
      body: Obx(() => screens[controller.selectedIndex.value]),
    );
  }
}
