import 'cubit/layout_cubit.dart';
import 'bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import '../../../core/helpers/di/di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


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
            bottomNavigationBar: CustomBottomNavigationBar(
              currentIndex: cubit.currentIndex,
              onItemTap: (int index) => cubit.updatePageIndex(index),
            ),
          );
        },
      ),
    );
  }
}
