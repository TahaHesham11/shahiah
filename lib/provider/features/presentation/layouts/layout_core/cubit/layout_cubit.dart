import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../layout_screen/commissions/view/commission_view.dart';
import '../../layout_screen/home/view/home_view.dart';
import '../../layout_screen/product_management/view/product_management_view.dart';
import '../../layout_screen/profile/view/profile_view.dart';

part 'layout_state.dart';

class LayoutCubit extends Cubit<LayoutState> {
  LayoutCubit() : super(LayoutInitial());

  static LayoutCubit get(context) => BlocProvider.of(context);

  int bottomNavIndex = 0;
  // ❌ إزالة PageController

  List<Widget> bodyScreens = [
    const HomeView(),
    ProductManagementView(),
    const SizedBox(), // مكان الزر العائم
    const CommissionView(),
    const ProfileView(),
  ];

  void changeBottomNavIndex(int index) {
    if (bottomNavIndex != index) {
      bottomNavIndex = index;
      emit(ChangeBottomNavState());
    }
  }

  void changePage(int index) {
    if (bottomNavIndex != index) {
      bottomNavIndex = index;
      emit(ChangePageState()); // ✅ التغيير فقط بدون تحريك PageView
    }
  }
}