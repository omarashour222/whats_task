import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:whats_task/screens/chats_screen/cubit/option_cubit.dart';
import 'package:whats_task/screens/main_view/views/main_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OptionCubit(),

      child: GetMaterialApp(
        home: MainView(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
