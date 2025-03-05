import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/helpers/translation/all_translation.dart';

import '../../modules/more/more_screen.dart';
import '../../modules/notification/notification_screen.dart';
import '../../modules/orders/view/orders_screen.dart';

part 'layout_state.dart';

class LayoutCubit extends Cubit<LayoutState> {
  LayoutCubit() : super(LayoutInitial());

  static LayoutCubit of(BuildContext context) => BlocProvider.of(context);

  List<Widget> screensList = [
    // const HomeScreen(),
    const OrdersScreen(),
    const OrdersScreen(),
    const NotificationScreen(),
    const MoreScreen(),
  ];

  String get title {
    switch (currentIndex) {
      case 0:
        return 'home'.tr();
      case 1:
        return 'my_requests'.tr();
      case 2:
        return 'notification'.tr();
      case 3:
        return 'my_profile'.tr();
      default:
        return 'home'.tr();
    }
  }

  int currentIndex = 0;
  Widget currentWidget = const OrdersScreen();

  void updatePageIndex(int val) {
    currentIndex = val;
    currentWidget = screensList[currentIndex];
    emit(UpdatePageIndexState());
  }
}
