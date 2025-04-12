import 'account_data_view.dart';
import 'package:flutter/material.dart';
import '../../../../common/app_text.dart';
import '../../../../core/consts/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/models/user_response/provider_data.dart';
import '../../../../core/helpers/navigator/named_navigator_impl.dart';


class ProfileViewHeader extends StatelessWidget {
  final ProviderData? model;

  const ProfileViewHeader({super.key, this.model});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => NamedNavigatorImpl.push(const AccountDataView()),
      child: Container(
        width: 350.w,
        height: 84.h,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColors.primaryColorLight),
        child: Row(
          children: [
            CircleAvatar(
              radius: 50.r,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(50.r),
                child: Image.network(model?.family?.image ?? ''),
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  model?.fullName ?? '',
                  color: AppColors.kPrimary,
                ),
                AppText(
                  model?.family?.name ?? '',
                  color: AppColors.textColor,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
