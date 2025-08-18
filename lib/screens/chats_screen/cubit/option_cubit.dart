import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'option_state.dart';

class OptionCubit extends Cubit<OptionState> {
  OptionCubit() : super(OptionInitial());
  int selectedIndex = 0;

  void option(int i) {
    selectedIndex = i;
    emit(OptionLogic());
  }
}
