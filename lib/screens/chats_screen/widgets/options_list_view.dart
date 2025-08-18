import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:whats_task/screens/chats_screen/cubit/option_cubit.dart';
import 'package:whats_task/screens/chats_screen/widgets/options.dart';

class OptionsListView extends StatelessWidget {
  const OptionsListView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> optionsData = [
      {
        "text": "All",
        "bgColor":
            Theme.of(context).brightness == Brightness.dark
                ? const Color(0xff222222)
                : const Color(0xfff4f4f4),
        "textColor": const Color(0xff6c6c6c),
      },
      {
        "text": "Unread 92",
        "bgColor":
            Theme.of(context).brightness == Brightness.dark
                ? const Color(0xff222222)
                : const Color(0xfff4f4f4),
        "textColor": const Color(0xff6c6c6c),
      },
      {
        "text": "Favorites 1",
        "bgColor":
            Theme.of(context).brightness == Brightness.dark
                ? const Color(0xff222222)
                : const Color(0xfff4f4f4),
        "textColor": const Color(0xff6c6c6c),
      },
      {
        "text": "Groups 40",
        "bgColor":
            Theme.of(context).brightness == Brightness.dark
                ? const Color(0xff222222)
                : const Color(0xfff4f4f4),
        "textColor": const Color(0xff6c6c6c),
      },
      {
        "text": null,
        "bgColor":
            Theme.of(context).brightness == Brightness.dark
                ? const Color(0xff222222)
                : const Color(0xfff4f4f4),
        "textColor": const Color(0xff6c6c6c),
      },
    ];

    return BlocBuilder<OptionCubit, OptionState>(
      builder: (context, state) {
        final cubit = context.read<OptionCubit>();
        return SizedBox(
          height: 35,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (c, i) {
              final bool isSelected = cubit.selectedIndex == i;
              return GestureDetector(
                onTap: () {
                  cubit.option(i);
                },
                child: Options(
                  text: optionsData[i]["text"],
                  bgColor:
                      isSelected
                          ? const Color(0xffd9fcd2)
                          : optionsData[i]["bgColor"],
                  textColor:
                      isSelected ? Colors.black : optionsData[i]["textColor"],
                  isIcon: optionsData[i]["text"] == null,
                ),
              );
            },
            separatorBuilder: (c, i) => const SizedBox(width: 10),
            itemCount: optionsData.length,
          ),
        );
      },
    );
  }
}
