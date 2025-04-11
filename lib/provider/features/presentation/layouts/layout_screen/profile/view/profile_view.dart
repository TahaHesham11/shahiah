import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../../common/loader/app_loader.dart';
import '../../../../../../../core/consts/app_colors.dart';
import '../../../../../../../core/consts/strings.dart';
import '../../../../../../../core/helpers/extensions.dart';
import '../../../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../../../feature/user/modules/more/more_imports.dart';
import '../../../../widgets/custom_app_bar.dart';
import '../../../../widgets/my_text.dart';
import '../../../more_view/account_data/account_data_view.dart';
import '../../../more_view/account_data/cubit/account_data_cubit.dart';
import '../components/profile_item.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomAppBar(text: 'More'.tr, isBack: true),
            Padding(
              padding: EdgeInsets.all(25.0.r),
              child: Column(
                children: [
                  BlocBuilder<AccountDataCubit, AccountDataState>(
                    builder: (context, state) {
                      final cubit = AccountDataCubit.of(context);
                      if (cubit.getProfileProviderModel != null) {
                        return GestureDetector(
                          onTap: () => NamedNavigatorImpl.push(const AccountDataView()),
                          child: Container(
                            width: 350.w,
                            height: 84.h,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10.r), color: AppColors.primaryColorLight),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 50.r,
                                  child: ClipRRect(
                                      borderRadius: BorderRadius.circular(50.r),
                                      child: Image.network(cubit.getProfileProviderModel!.data!.family!.image!)),
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    MyText(
                                      text: cubit.getProfileProviderModel!.data!.fullName!,
                                      color: AppColors.kPrimary,
                                    ),
                                    MyText(
                                      text: cubit.getProfileProviderModel!.data!.family!.name!,
                                      color: AppColors.textColor,
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                IconButton(onPressed: () {}, icon: const Icon(Icons.arrow_forward_ios_sharp))
                              ],
                            ),
                          ),
                        );
                      } else {
                        return const AppLoader();
                      }
                    },
                  ),
                  Container(
                    margin: EdgeInsetsDirectional.symmetric(vertical: 20.r),
                    height: 235.h,
                    width: 350.w,
                    decoration:
                        BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColors.primaryColorLight),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.settings, color: AppColors.kPrimary),
                            SizedBox(width: 10.w),
                            MyText(text: 'Settings'.tr, color: AppColors.kPrimary)
                          ],
                        ),
                        Row(
                          children: [
                            SvgPicture.asset(AppImages.notification,
                                width: 20.w, height: 20.h, color: AppColors.textColor),
                            SizedBox(
                              width: 10.w,
                            ),
                            MyText(text: 'Notifications'.tr),
                            const Spacer(),
                            BlocBuilder<ProfileCubit, ProfileState>(
                              builder: (context, state) {
                                final cubit = ProfileCubit.of(context);
                                return Switch(
                                  value: cubit.isSwitch,
                                  activeColor: AppColors.kPrimary,
                                  inactiveThumbColor: Colors.grey,
                                  onChanged: (value) => cubit.changeSwitch(),
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 450.h,
                    width: 350.w,
                    decoration:
                        BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColors.primaryColorLight),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        ProfileItem(
                          label: 'who_we_are'.tr,
                          onItemTap: () => NamedNavigatorImpl.push(const StaticPagesScreen(page: StaticPages.about)),
                        ),
                        ProfileItem(
                          label: 'FAQs'.tr,
                          onItemTap: () => NamedNavigatorImpl.push(const Faqs()),
                        ),
                        ProfileItem(
                          label: 'Terms & Conditions'.tr,
                          onItemTap: () => NamedNavigatorImpl.push(const StaticPagesScreen(page: StaticPages.terms)),
                        ),
                        ProfileItem(
                          label: 'Privacy Policy'.tr,
                          onItemTap: () => NamedNavigatorImpl.push(const StaticPagesScreen(page: StaticPages.privacy)),
                        ),
                        ProfileItem(
                          label: 'share app'.tr,
                          onItemTap: () async {
                            final box = context.findRenderObject() as RenderBox?;
                            await Share.shareUri(
                              Uri.parse(AppStrings.baseUrl + AppStrings.userType),
                              sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
                            );
                          },
                        ),
                        ProfileItem(label: 'Rate the application on stores'.tr, onItemTap: () {}),
                        ProfileItem(
                          label: 'Contact Us'.tr,
                          onItemTap: () => NamedNavigatorImpl.push(const ContactUsScreen()),
                        ),
                        ProfileItem(label: 'Delete account'.tr, onItemTap: () {}),
                      ],
                    ),
                  ),
                  const LogOutBtn(),
                  5.sbH,
                  const DeleteAccountBtn(),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
