import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../../common/app_text.dart';
import '../../../../../../../core/consts/app_colors.dart';
import '../../../../../../../core/consts/strings.dart';
import '../../../../../../../core/helpers/extensions.dart';
import '../../../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../../../feature/user/modules/more/more_imports.dart';
import '../../../more_view/account_data/account_data_view.dart';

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
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          final cubit = ProfileCubit.of(context);
          return SingleChildScrollView(
            padding: EdgeInsets.all(25.r),
            child: Column(
              children: [
                GestureDetector(
                  onTap: () => NamedNavigatorImpl.push(const AccountDataView()),
                  child: Container(
                    width: 350.w,
                    height: 84.h,
                    decoration:
                        BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColors.primaryColorLight),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 50.r,
                          child: ClipRRect(
                              borderRadius: BorderRadius.circular(50.r),
                              child: Image.network(cubit.providerData?.family?.image ?? '')),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(
                              cubit.providerData?.fullName ?? '',
                              color: AppColors.kPrimary,
                            ),
                            AppText(
                              cubit.providerData?.family?.name ?? '',
                              color: AppColors.textColor,
                            ),
                          ],
                        ),
                        const Spacer(),
                        IconButton(onPressed: () {}, icon: const Icon(Icons.arrow_forward_ios_sharp))
                      ],
                    ),
                  ),
                ),
                Container(
                  margin: EdgeInsetsDirectional.symmetric(vertical: 20.r),
                  padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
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
                            value: cubit.isSwitch,
                            activeColor: AppColors.kPrimary,
                            inactiveThumbColor: Colors.grey,
                            onChanged: (value) => cubit.changeSwitch(),
                          ),
                        ],
                      ),
                      MoreItemRow(
                        label: 'who_we_are'.tr,
                        onItemTap: () => NamedNavigatorImpl.push(const StaticPagesScreen(page: StaticPages.about)),
                      ),
                      MoreItemRow(
                        label: 'FAQs'.tr,
                        onItemTap: () => NamedNavigatorImpl.push(const Faqs()),
                      ),
                      MoreItemRow(
                        label: 'Terms & Conditions'.tr,
                        onItemTap: () => NamedNavigatorImpl.push(const StaticPagesScreen(page: StaticPages.terms)),
                      ),
                      MoreItemRow(
                        label: 'Privacy Policy'.tr,
                        onItemTap: () => NamedNavigatorImpl.push(const StaticPagesScreen(page: StaticPages.privacy)),
                      ),
                      MoreItemRow(
                        label: 'share app'.tr,
                        onItemTap: () async {
                          final box = context.findRenderObject() as RenderBox?;
                          await Share.shareUri(
                            Uri.parse(AppStrings.baseUrl + AppStrings.userType),
                            sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
                          );
                        },
                      ),
                      MoreItemRow(label: 'Rate the application on stores'.tr, onItemTap: () {}),
                      MoreItemRow(
                        label: 'Contact Us'.tr,
                        onItemTap: () => NamedNavigatorImpl.push(const ContactUsScreen()),
                      ),
                      MoreItemRow(label: 'Delete account'.tr, onItemTap: () {}),
                    ],
                  ),
                ),
                const LogOutBtn(),
                5.sbH,
                const DeleteAccountBtn(),
              ],
            ),
          );
        },
      ),
    );
  }
}
