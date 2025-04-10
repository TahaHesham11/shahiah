import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shahiah/features/presentation/layouts/layout_core/cubit/layout_cubit.dart';

import 'components/custom_navigation_nav_bar.dart';

class LayoutView extends StatefulWidget {
  final int current;

  const LayoutView({super.key, this.current = 0});

  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LayoutCubit(),
      child: BlocConsumer<LayoutCubit, LayoutState>(
        listener: (context, state) {
          // TODO: implement listener
        },
        builder: (context, state) {
          final cubit = LayoutCubit.get(context);
          return Scaffold(
            body: cubit.bodyScreens[cubit.bottomNavIndex], // ✅ عرض الشاشة الحالية مباشرة
            bottomNavigationBar: CustomBottomNavBar(
              current: cubit.bottomNavIndex,
              onTap: (index) {
                cubit.changePage(index); // ✅ تغيير الفهرس فقط
              },
            ),
          );
        },
      ),
    );
  }
}
