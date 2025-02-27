import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../common/app_text.dart';
import '../../core/consts/app_colors.dart';
import '../../core/helpers/di/di.dart';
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
          return Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Scaffold(
                appBar: (cubit.currentIndex == 0 || cubit.currentIndex == 2)
                    ? null
                    : AppBar(
                        title: AppText(cubit.title, color: AppColors.kWhite, size: 18.sp, weight: FontWeight.w500),
                        backgroundColor: AppColors.kPrimary,
                      ),
                body: cubit.currentWidget,
                // bottomNavigationBar: CustomBottomNavigationBar(
                //   currentIndex: cubit.currentIndex,
                //   onItemTap: (int index) => cubit.updatePageIndex(newVal: index),
                // ),
              ),
              CustomBottomNavigationBar(
                currentIndex: cubit.currentIndex,
                onItemTap: (int index) => cubit.updatePageIndex(index),
              ),
            ],
          );
        },
      ),
    );
  }
}
