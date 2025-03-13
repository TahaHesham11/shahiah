import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../common/app_text.dart';
import '../../../../common/bottom_sheet_helper.dart';
import '../../../../common/btn/custom_button.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/local/user_preferences/user_preferences_helper.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../../../../core/helpers/validator/order_validators.dart';
import '../cubit/new_home_cubit.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewHomeCubit, NewHomeState>(
      builder: (context, state) {
        final cubit = NewHomeCubit.of(context);
        return Container(
          height: 170,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(AppImages.logoSvg, width: 40, height: 40),
                      4.sbW,
                      AppText(
                        '${'welcome'.tr} ${UserPreferencesHelper().getUserPreference()?.user?.fullName} !',
                        weight: FontWeight.w400,
                        size: 20,
                        color: AppColors.textColor2,
                      ),
                    ],
                  ),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color.fromRGBO(217, 217, 217, 0.5),
                    ),
                    child: SvgPicture.asset(
                      AppImages.notification,
                      width: 20,
                      height: 20,
                      colorFilter: const ColorFilter.mode(Colors.red, BlendMode.srcIn),
                    ),
                  )
                ],
              ),
              20.sbH,
              Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: TextFormField(
                        controller: cubit.searchController,
                        validator: AppValidators.defaultValidator,
                        // onChanged: (v) => cubit.search(v),
                        textAlign: TextAlign.start,
                        onTapOutside: (v) => FocusScope.of(context).requestFocus(FocusNode()),
                        style: const TextStyle(fontSize: 14, color: AppColors.textColor, fontWeight: FontWeight.w500),
                        decoration: InputDecoration(
                          fillColor: AppColors.kWhite,
                          errorStyle: const TextStyle(color: AppColors.kPrimary),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                          hintText: 'search'.tr,
                          alignLabelWithHint: true,
                          prefixIcon: const Icon(Icons.search, color: Colors.grey),
                          labelStyle:
                              const TextStyle(fontSize: 14, color: AppColors.textColor, fontWeight: FontWeight.w400),
                          hintStyle:
                              const TextStyle(fontSize: 14, color: AppColors.textColor, fontWeight: FontWeight.w400),
                          filled: true,
                          enabledBorder:
                              _enabledBorders.copyWith(borderSide: const BorderSide(color: AppColors.kWhite)),
                          disabledBorder: _borders.copyWith(
                            borderSide: const BorderSide(width: 1, color: AppColors.textColor),
                          ),
                          focusedBorder:
                              _borders.copyWith(borderSide: const BorderSide(width: 1, color: AppColors.kPrimary)),
                          errorBorder:
                              _borders.copyWith(borderSide: const BorderSide(width: 1, color: AppColors.kPrimary)),
                          border: _borders.copyWith(borderSide: const BorderSide(width: 1)),
                        ),
                      ),
                    ),
                  ),
                  8.sbW,
                  GestureDetector(
                    onTap: () {
                      BottomSheetHelper.gShowModalBottomSheet(
                        context: context,
                        content: Column(
                          children: [
                            ...List.generate(
                              3,
                              (index) {
                                List<String> filterText = ['التصنيف', 'المنطقة', 'المدينة'];
                                return Container(
                                  height: 45,
                                  margin: const EdgeInsets.symmetric(vertical: 8),
                                  padding: const EdgeInsets.symmetric(horizontal: 8),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          AppText(filterText[index], weight: FontWeight.w400, size: 18),
                                          const Icon(Icons.arrow_forward_ios),
                                        ],
                                      ),
                                      if (index != 2) const Divider(),
                                    ],
                                  ),
                                );
                              },
                            ),
                            CustomButton(
                              onBtnTap: () {},
                              buttonText: 'done'.tr,
                            ),
                          ],
                        ),
                      );
                    },
                    child: SvgPicture.asset(AppImages.filter, width: 46, height: 46),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(170);
}

const InputBorder _borders = OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(25)),
  borderSide: BorderSide(style: BorderStyle.solid, color: AppColors.kPrimary, width: 1),
);

const InputBorder _enabledBorders = OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(25)),
  borderSide: BorderSide(style: BorderStyle.solid, color: AppColors.kPrimary),
);
