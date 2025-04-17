import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../common/alert_message.dart';
import '../../../../common/app_text.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/consts/enums.dart';
import '../../../../core/consts/strings.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../../more/more_imports.dart';
import 'profile_view_header.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  @override
  void initState() {
    super.initState();
    final cubit = ProfileCubit.of(context);
    final model = cubit.providerData;

    cubit.fullName.text = model?.fullName ?? '';
    cubit.phoneNumber.text = model?.phone ?? '';
    cubit.emailAddress.text = model?.email ?? '';
    cubit.cityController.text = model?.family?.city?.name ?? '';
    cubit.regionController.text = model?.family?.region?.name ?? '';
    cubit.districtController.text = model?.family?.district?.name ?? '';
    cubit.familyName.text = model?.family?.name ?? '';
    cubit.date.text = model?.createdAt ?? '';
    cubit.describe.text = model?.family?.description ?? '';
    cubit.name.text = model?.family?.name ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AppText('More'.tr, color: AppColors.kWhite, size: 18),
        backgroundColor: AppColors.kPrimary,
      ),
      body: BlocConsumer<ProfileCubit, ProfileState>(
        listener: (context, state) {
          if (state is SuccessNotificationState)
            showSuccessToast(context, msg: state.message);
        },
        builder: (context, state) {
          final cubit = ProfileCubit.of(context);
          return SingleChildScrollView(
            padding: EdgeInsets.all(25.r),
            child: Column(
              children: [
                ProfileViewHeader(model: cubit.providerData),
                Container(
                  margin: EdgeInsetsDirectional.symmetric(vertical: 20.r),
                  padding:
                      EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),
                    color: AppColors.primaryColorLight,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.settings, color: AppColors.kPrimary),
                          10.sbW,
                          AppText('Settings'.tr, color: AppColors.kPrimary)
                        ],
                      ),
                      Row(
                        children: [
                          SvgPicture.asset(
                            AppImages.notification,
                            width: 20.w,
                            height: 20.h,
                            color: AppColors.textColor,
                          ),
                          10.sbW,
                          AppText('Notifications'.tr),
                          const Spacer(),
                          Switch(
                            value: cubit.providerData?.isNotifiable ?? false,
                            activeColor: AppColors.kPrimary,
                            inactiveThumbColor: Colors.grey,
                            onChanged: (v) => cubit.toggleNotifications(v),
                          ),
                        ],
                      ),
                      MoreItemRow(
                        label: 'who_we_are'.tr,
                        onItemTap: () => NamedNavigatorImpl.push(
                            const StaticPagesScreen(
                                page: SettingsStatus.about_us)),
                      ),
                      MoreItemRow(
                        label: 'FAQs'.tr,
                        onItemTap: () => NamedNavigatorImpl.push(const Faqs()),
                      ),
                      MoreItemRow(
                        label: 'Terms & Conditions'.tr,
                        onItemTap: () => NamedNavigatorImpl.push(
                            const StaticPagesScreen(
                                page: SettingsStatus.terms)),
                      ),
                      MoreItemRow(
                        label: 'Privacy Policy'.tr,
                        onItemTap: () => NamedNavigatorImpl.push(
                            const StaticPagesScreen(
                                page: SettingsStatus.privacy)),
                      ),
                      MoreItemRow(
                        label: 'share app'.tr,
                        onItemTap: () async {
                          final box = context.findRenderObject() as RenderBox?;
                          await Share.shareUri(
                            Uri.parse(AppStrings.baseUrl + AppStrings.userType),
                            sharePositionOrigin:
                                box!.localToGlobal(Offset.zero) & box.size,
                          );
                        },
                      ),
                      MoreItemRow(
                          label: 'Rate the application on stores'.tr,
                          onItemTap: () {}),
                      MoreItemRow(
                        label: 'Contact Us'.tr,
                        onItemTap: () =>
                            NamedNavigatorImpl.push(const ContactUsScreen()),
                      ),
                      const LogOutBtn(),
                      5.sbH,
                      const DeleteAccountBtn(),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
