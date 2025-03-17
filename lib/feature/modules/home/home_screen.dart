import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/helpers/di/di.dart';
import '../../../core/helpers/extensions.dart';
import 'cubit/new_home_cubit.dart';
import 'widgets/categories/categories_sec.dart';
import 'widgets/family/family_section.dart';
import 'widgets/home_app_bar.dart';
import 'widgets/home_slider.dart';
import 'widgets/products/products_sec.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<NewHomeCubit>()..init(),
      child: BlocBuilder<NewHomeCubit, NewHomeState>(
        builder: (context, state) {
          return Scaffold(
            appBar: const HomeAppBar(),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  16.sbH,
                  const HomeBanners(),
                  16.sbH,
                  const FamilySection(),
                  16.sbH,
                  const CategorySection(),
                  16.sbH,
                  const ProductSection(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
