import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/helpers/di/di.dart';
import '../../../../core/helpers/local/cache_helper.dart';
import '../../../../core/helpers/local/enum_init.dart';
import '../../../../provider/features/presentation/layouts/layout_screen/commissions/view/commission_view.dart';
import '../../../../provider/features/presentation/layouts/layout_screen/home/view/provider_home_view.dart';
import '../../../../provider/features/presentation/layouts/layout_screen/product_management/view/product_management_view.dart';
import '../../../../provider/features/presentation/layouts/layout_screen/profile/view/profile_view.dart';
import '../../auth/login/login_imports.dart';
import '../../modules/chat/view/all_chats_screen.dart';
import '../../modules/favorite/favorite_screen.dart';
import '../../modules/home/home_screen.dart';
import '../../modules/more/more_imports.dart';

part 'layout_state.dart';

class LayoutCubit extends Cubit<LayoutState> {
  LayoutCubit() : super(LayoutInitial());

  static LayoutCubit of(context) => BlocProvider.of(context);

  bool get isUser {
    var userType = di<CacheHelper>().get(CachingKey.userType);
    return userType == UserType.user.name ? true : false;
  }

  List<Widget> screensList = [
    const HomeScreen(),
    const FavoritesScreen(),
    const AllChatScreen(),
    const ProfileScreen(),
    const MoreScreen(),
  ];

  int currentIndex = 0;

  void updatePageIndex(int val) {
    currentIndex = val;
    emit(UpdatePageIndexState());
  }

  List<Widget> providerScreensList = [
    const ProviderHomeScreen(),
    const ProductManagementView(),
    const AllChatScreen(),
    const CommissionScreen(),
    const ProfileView(),
  ];
}
