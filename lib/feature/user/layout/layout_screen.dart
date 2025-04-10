import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/helpers/di/di.dart';
import 'bottom_navigation_bar.dart';
import 'cubit/layout_cubit.dart';

class LayoutScreen extends StatelessWidget {
  const LayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<LayoutCubit>(),
      child: BlocBuilder<LayoutCubit, LayoutState>(
        builder: (context, state) {
          final cubit = LayoutCubit.of(context);
          return Scaffold(
            body: cubit.screensList[cubit.currentIndex],
            bottomNavigationBar: CustomBtnBar(index: cubit.currentIndex, onTap: (i) => cubit.updatePageIndex(i)),
            // body: cubit.bodyScreens[cubit.bottomNavIndex], // ✅ عرض الشاشة الحالية مباشرة
            // bottomNavigationBar: CustomBottomNavBar(
            //   current: cubit.bottomNavIndex,
            //   onTap: (index) {
            //     cubit.changePage(index); // ✅ تغيير الفهرس فقط
            //   },
            // ),
          );
        },
      ),
    );
  }
}
