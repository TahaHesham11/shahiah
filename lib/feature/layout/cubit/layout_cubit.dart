import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../modules/home/home_screen.dart';
import '../../modules/more/more_imports.dart';

part 'layout_state.dart';

class LayoutCubit extends Cubit<LayoutState> {
  LayoutCubit() : super(LayoutInitial());

  static LayoutCubit of(context) => BlocProvider.of(context);

  List<Widget> screensList = [
    const HomeScreen(),
    const Center(child: Text('المفضلات')),
    const Center(child: Text('الملف الشخصي')),
    const ProfileScreen(),
    const MoreScreen(),
  ];

  int currentIndex = 0;
  // Widget currentWidget = const HomeScreen();

  void updatePageIndex(int val) {
    currentIndex = val;
    // currentWidget = screensList[currentIndex];
    emit(UpdatePageIndexState());
  }
}
