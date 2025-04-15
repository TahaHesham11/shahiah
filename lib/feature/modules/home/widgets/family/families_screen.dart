import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../common/app_text.dart';
import '../../../../../core/consts/app_colors.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../core/helpers/validator/app_validators.dart';
import '../../../../../core/models/home/families_model.dart';
import '../../cubit/home_cubit.dart';
import 'family_card.dart';

class FamiliesScreen extends StatelessWidget {
  final FamiliesResponse? model;
  final HomeCubit cubit;

  const FamiliesScreen({super.key, this.model, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.kPrimary,
        title: AppText('families'.tr,
            color: AppColors.kWhite, weight: FontWeight.w400, size: 18),
        leading: const BackButton(color: AppColors.kWhite),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(10.0.r),
              child: TextFormField(
                controller: cubit.searchController,
                validator: AppValidators.defaultValidator,
                onFieldSubmitted: (v) => cubit.filterFamilies(v),
                textAlign: TextAlign.start,
                onTapOutside: (v) =>
                    FocusScope.of(context).requestFocus(FocusNode()),
                style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textColor,
                    fontWeight: FontWeight.w500),
                decoration: InputDecoration(
                  fillColor: AppColors.kWhite,
                  errorStyle: const TextStyle(color: AppColors.kPrimary),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                  hintText: 'search'.tr,
                  alignLabelWithHint: true,
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  labelStyle: const TextStyle(
                      fontSize: 14,
                      color: AppColors.textColor,
                      fontWeight: FontWeight.w400),
                  hintStyle: const TextStyle(
                      fontSize: 14,
                      color: AppColors.textColor,
                      fontWeight: FontWeight.w400),
                  filled: true,
                  enabledBorder: _enabledBorders.copyWith(
                      borderSide: const BorderSide(color: AppColors.kWhite)),
                  disabledBorder: _borders.copyWith(
                    borderSide:
                        const BorderSide(width: 1, color: AppColors.textColor),
                  ),
                  focusedBorder: _borders.copyWith(
                      borderSide: const BorderSide(
                          width: 1, color: AppColors.kPrimary)),
                  errorBorder: _borders.copyWith(
                      borderSide: const BorderSide(
                          width: 1, color: AppColors.kPrimary)),
                  border:
                      _borders.copyWith(borderSide: const BorderSide(width: 1)),
                ),
              ),
            ),
            4.sbH,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'families_list'.tr,
                  style: const TextStyle(
                      fontWeight: FontWeight.w400, fontSize: 20),
                ),
              ],
            ),
            BlocBuilder(
              bloc: cubit,
              builder: (context, state) {
                final families = cubit.filteredFamilies;

                if (state is GetFamiliesLoadingState) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (families.isEmpty) {
                  return const Center(child: Text('لا يوجد اسر'));
                }
                return Expanded(
                  child: GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      childAspectRatio: 0.6,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                    ),
                    itemCount: families.length, // Use filtered families
                    itemBuilder: (context, index) => FamilyCard(
                      model: families[index],
                      cubit: cubit,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

const InputBorder _borders = OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(25)),
  borderSide:
      BorderSide(style: BorderStyle.solid, color: AppColors.kPrimary, width: 1),
);
const InputBorder _enabledBorders = OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(25)),
  borderSide: BorderSide(style: BorderStyle.solid, color: AppColors.kPrimary),
);
