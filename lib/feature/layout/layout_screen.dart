import 'cubit/layout_cubit.dart';
import 'bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import '../../core/helpers/di/di.dart';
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
            body: cubit.isUser == true
                ? cubit.screensList[cubit.currentIndex]
                : cubit.providerScreensList[cubit.currentIndex],
            bottomNavigationBar: CustomNavBar(
              index: cubit.currentIndex,
              onTap: (i) => cubit.updatePageIndex(i),
              isUser: cubit.isUser == true,
            ),
          );
        },
      ),
    );
  }
}
