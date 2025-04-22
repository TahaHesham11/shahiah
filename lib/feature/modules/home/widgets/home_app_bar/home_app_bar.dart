import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../common/app_text.dart';
import '../../../../../core/consts/app_colors.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/helpers/local/user_preferences/user_preferences_helper.dart';
import '../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../core/helpers/translation/all_translation.dart';
import '../../../../notification/notification_view.dart';
import '../../cubit/home_cubit.dart';
import 'home_filter_icon.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        final cubit = HomeCubit.of(context);
        return Container(
          height: 140,
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          margin: EdgeInsets.only(top: 12.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  SvgPicture.asset(AppImages.logoSvg,
                      width: 40.w, height: 40.h),
                  4.sbW,
                  AppText(
                    '${'welcome'.tr} ${UserPreferencesHelper().getUserPreference()?.user?.fullName} !',
                    weight: FontWeight.w400,
                    size: 20,
                    color: AppColors.textColor2,
                  ),
                ],
              ),
              Row(
                children: [
                  HomeFilterIcon(cubit: cubit),
                  GestureDetector(
                    onTap: () =>
                        NamedNavigatorImpl.push(const NotificationView()),
                    child: Container(
                      width: 40.w,
                      height: 40.h,
                      decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color.fromRGBO(217, 217, 217, 0.5)),
                      child: SvgPicture.asset(
                        AppImages.notification,
                        width: 20.w,
                        height: 20.h,
                        colorFilter:
                            const ColorFilter.mode(Colors.red, BlendMode.srcIn),
                      ),
                    ),
                  )
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(140);
}
