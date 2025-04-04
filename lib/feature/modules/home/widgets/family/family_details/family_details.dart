import 'widgets.dart';
import 'family_details_widgets.dart';
import 'package:flutter/material.dart';
import '../../../cubit/home_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../common/app_text.dart';
import '../../../../../../core/consts/app_colors.dart';
import '../../../../../../common/loader/app_loader.dart';


class FamilyDetailsScreen extends StatelessWidget {
  const FamilyDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.kPrimary,
        title: const AppText('تفاصيل الأسرة', color: AppColors.kWhite, weight: FontWeight.w400, size: 18),
        leading: const BackButton(color: AppColors.kWhite),
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          final cubit = HomeCubit.of(context);
          final model = cubit.familiesDetailsResponse?.data;
          if (state is GetFamilyDetailsLoadingState) return const AppLoader();
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FamiliesDetailsSlider(model: model, cubit: cubit),
                buildFamilyInfo(model),
                buildCategories(model),
                buildProductList(model),
                buildReportButton(model),
              ],
            ),
          );
        },
      ),
    );
  }
}
