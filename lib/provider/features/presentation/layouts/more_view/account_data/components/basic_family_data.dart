import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../common/app_text.dart';
import '../../../../../../../common/custom_text_field.dart';
import '../../../../../../../core/consts/app_colors.dart';
import '../../../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../../../feature/user/modules/more/more_imports.dart';
import '../components/address_item.dart';

class BasicFamilyData extends StatelessWidget {
  const BasicFamilyData({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final cubit = ProfileCubit.of(context);
        return Container(
          margin: EdgeInsets.all(12.r),
          padding: EdgeInsets.all(10.r),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColors.pinColor),
          child: Column(
            children: [
              AppText(
                'Basic account data'.tr,
                size: 16.sp,
                color: AppColors.kBlack,
                weight: FontWeight.w400,
              ),
              CustomTextField(
                label: 'Full name'.tr,
                controller: cubit.fullName,
                type: TextInputType.name,
                hint: 'Full name'.tr,
                validation: validate(text: 'full name'.tr),
              ),
              CustomTextField(
                label: 'Phone number'.tr,
                controller: cubit.phoneNumber,
                type: TextInputType.name,
                hint: '01223522011',
                validation: validate(text: 'phone number'.tr),
              ),
              CustomTextField(
                label: 'Name'.tr,
                controller: cubit.name,
                type: TextInputType.name,
                hint: 'name'.tr,
                validation: validate(text: 'name'.tr),
              ),
              CustomTextField(
                label: 'Registration date'.tr,
                controller: cubit.date,
                type: TextInputType.datetime,
                hint: '11/12/2025',
                validation: validate(text: 'date'.tr),
              ),
              CustomTextField(
                label: 'Email Address'.tr,
                controller: cubit.emailAddress,
                type: TextInputType.emailAddress,
                hint: 'User@gmail.com',
                validation: validate(text: 'email Address'.tr),
              ),
              const AddressItem(),
            ],
          ),
        );
      },
    );
  }
}
