import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../common/app_text.dart';
import '../../../../../common/custom_drop_list.dart';
import '../../../../../common/custom_text_field.dart';
import '../../../../../common/loader/app_loader.dart';
import '../../../../../core/consts/app_colors.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../core/models/home/products_model.dart';
import '../../../../splash/cubit/splash/splash_cubit.dart';
import '../../cubit/home_cubit.dart';
import '../family/family_details/family_details.dart';
import 'products_card.dart';

class ProductScreen extends StatefulWidget {
  final ProductsResponse? model;

  const ProductScreen({super.key, this.model});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  int? selectedRegionId;
  int? selectedCityId;

  @override
  void initState() {
    super.initState();
    final cubit = SplashCubit.of(context);
    cubit.getCitiesByRegionId(1);
    SplashCubit.of(context).getRegionsByCountryId();

    cubit.getDistrictsByCityId();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        final cubit = HomeCubit.of(context);

        return Scaffold(
          appBar: AppBar(
            backgroundColor: AppColors.kPrimary,
            title: AppText('المنتجات'.tr,
                color: AppColors.kWhite, weight: FontWeight.w400, size: 18.sp),
            leading: BackButton(
              color: AppColors.kWhite,
              onPressed: () {
                NamedNavigatorImpl.pop();
                cubit.getHomeProducts();
              },
            ),
          ),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.r),
            child: Column(
              children: [
                24.sbH,
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: TextFormField(
                    controller: cubit.searchController,
                    validator: AppValidators.defaultValidator,
                    onFieldSubmitted: (v) =>
                        cubit.getHomeProducts(name: v.trim()),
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
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 16),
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
                          borderSide:
                              const BorderSide(color: AppColors.kWhite)),
                      disabledBorder: _borders.copyWith(
                        borderSide: const BorderSide(
                            width: 1, color: AppColors.textColor),
                      ),
                      focusedBorder: _borders.copyWith(
                          borderSide: const BorderSide(
                              width: 1, color: AppColors.kPrimary)),
                      errorBorder: _borders.copyWith(
                          borderSide: const BorderSide(
                              width: 1, color: AppColors.kPrimary)),
                      border: _borders.copyWith(
                          borderSide: const BorderSide(width: 1)),
                    ),
                  ),
                ),
                12.sbH,
                BlocBuilder<SplashCubit, SplashState>(
                  builder: (context, splashState) {
                    final splashCubit = SplashCubit.of(context);
                    return Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: Skeletonizer(
                            effect: const PulseEffect(),
                            enabled: splashState is GetRegionsLoading,
                            child: CustomDropList(
                              hintText: 'region'.tr,
                              initialValue: splashCubit.selectedRegion,
                              list: splashCubit.regionsNameList ?? [],
                              onChanged: (value) async {
                                selectedRegionId = value.id;
                                splashCubit.selectedRegion = value;
                                await splashCubit
                                    .getCitiesByRegionId(selectedRegionId);
                                cubit.getHomeProducts(
                                    region: value.id.toString());
                                print(value.id);
                              },
                            ),
                          ),
                        ),
                        24.sbW,
                        Expanded(
                          flex: 1,
                          child: Skeletonizer(
                            effect: const PulseEffect(),
                            enabled: splashState is GetCitiesLoading,
                            child: CustomDropList(
                              hintText: 'city'.tr,
                              isReadOnly: splashCubit.selectedRegion == null,
                              initialValue: splashCubit.selectedCity,
                              list: splashCubit.citiesNameList ?? [],
                              onChanged: (value) async {
                                selectedCityId = value.id;
                                splashCubit.selectedCity = value;
                                // splashCubit.getCityIdByName();
                                await splashCubit
                                    .getDistrictsByCityId(selectedCityId);
                                cubit.getHomeProducts(
                                    city: value.id.toString());
                                splashCubit
                                    .getDistrictsByCityId(selectedCityId);
                              },
                            ),
                          ),
                        ),
                        24.sbW,
                        Expanded(
                          flex: 1,
                          child: Skeletonizer(
                            effect: const PulseEffect(),
                            enabled: splashState is GetDistrictsLoading,
                            child: CustomDropList(
                              hintText: 'districts'.tr,
                              isReadOnly: splashCubit.selectedCity == null,
                              initialValue: splashCubit.selectedDistricts,
                              list: splashCubit.districtsNameList ?? [],
                              onChanged: (value) {
                                // widget.onDistrictChanged?.call(value);
                                log(value.toString());
                                // splashCubit.selectedDistricts = value;
                                // splashCubit.getDistrictIdByName();
                                cubit.getHomeProducts(
                                    city: value.id.toString());
                              },
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
                24.sbH,
                Expanded(
                  child: state is GetProductsLoadingState
                      ? const AppLoader()
                      : BlocBuilder<HomeCubit, HomeState>(
                          builder: (context, state) {
                            final product = cubit.productList;

                            if (state is GetProductsLoadingState) {
                              return const Center(
                                  child: CircularProgressIndicator());
                            }

                            if (product.isEmpty) {
                              return const Center(
                                  child: Text('لا يوجد منتجات'));
                            }
                            return ListView.builder(
                              itemCount: product.length,
                              itemBuilder: (context, index) {
                                var model = product[index];
                                return GestureDetector(
                                  onTap: () {
                                    NamedNavigatorImpl.push(
                                      BlocProvider.value(
                                        value: cubit
                                          ..getFamilyDetails(
                                              model.familyId.toString() ?? ''),
                                        child: const FamilyDetailsScreen(),
                                      ),
                                    );
                                  },
                                  child: ProductCard(
                                      showPrice: true, model: model),
                                );
                              },
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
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
