import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:provider/provider.dart';
import 'package:whats_task/screens/chats_screen/cubit/option_cubit.dart';
import 'package:whats_task/screens/main_view/views/main_view.dart';
import 'package:whats_task/theme_provider.dart';

void main() {
  runApp(ChangeNotifierProvider(
    create: (context) => ThemeProvider(),
    child:MyApp() ,
  ) );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return BlocProvider(
      create: (context) => OptionCubit(),

      child: GetMaterialApp(
        
        themeMode: themeProvider.themeMode,
          theme: MyThemes.lightTheme,
          darkTheme: MyThemes.darkTheme,
        home: MainView(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
