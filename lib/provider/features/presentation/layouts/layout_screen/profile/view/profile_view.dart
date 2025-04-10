import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../../common/alert_message.dart';
import '../../../../../../../common/loader/app_loader.dart';
import '../../../../../../../core/consts/app_colors.dart';
import '../../../../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../../../../core/helpers/translation/all_translation.dart';
import '../../../../../../../feature/user/modules/more/more_imports.dart';
import '../../../../../../core/app_images.dart';
import '../../../../widgets/custom_app_bar.dart';
import '../../../../widgets/my_text.dart';
import '../../../auth/login/login_view.dart';
import '../../../more_view/about_us/about_us_view.dart';
import '../../../more_view/account_data/account_data_view.dart';
import '../../../more_view/account_data/cubit/account_data_cubit.dart';
import '../../../more_view/contact_us/contact_us_view.dart';
import '../../../more_view/privacy/privacy_view.dart';
import '../../../more_view/question/question_view.dart';
import '../../../more_view/terms/terms_view.dart';
import '../components/profile_item.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          final cubit = ProfileCubit.of(context);

          return SingleChildScrollView(
            child: Column(
              children: [
                CustomAppBar(text: 'More'.tr, isBack: true),
                Padding(
                  padding: EdgeInsets.all(25.0.r),
                  child: Column(
                    children: [
                      BlocBuilder<AccountDataCubit, AccountDataState>(
                        builder: (context, state) {
                          final accountDataCubit = AccountDataCubit.of(context);
                          if (accountDataCubit.getProfileProviderModel != null) {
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
                                          child: Image.network(
                                              accountDataCubit.getProfileProviderModel!.data!.family!.image!)),
                                    ),
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        MyText(
                                          text: accountDataCubit.getProfileProviderModel!.data!.fullName!,
                                          color: AppColors.kPrimary,
                                        ),
                                        MyText(
                                          text: accountDataCubit.getProfileProviderModel!.data!.family!.name!,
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
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.r), color: AppColors.primaryColorLight),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.settings,
                                  color: AppColors.kPrimary,
                                ),
                                SizedBox(
                                  width: 10.w,
                                ),
                                MyText(
                                  text: 'Settings'.tr,
                                  color: AppColors.kPrimary,
                                )
                              ],
                            ),
                            Container(
                              height: 1.h,
                              width: double.infinity,
                              color: AppColors.pinColor,
                            ),
                            Row(
                              children: [
                                const Icon(Icons.language),
                                SizedBox(
                                  width: 10.w,
                                ),
                                MyText(text: 'Language'.tr),
                                const Spacer(),
                                MyText(text: 'Arabic'.tr)
                                // Row(
                                //   children: [
                                //     GestureDetector(
                                //       onTap: () =>
                                //           cubit.changeLanguage(context, 'ar'),
                                //       child: MyText(text: 'Arabic'.tr),
                                //     ),
                                //     SizedBox(width: 16.w),
                                //     GestureDetector(
                                //       onTap: () =>
                                //           cubit.changeLanguage(context, 'en'),
                                //       child: MyText(text: 'English'.tr),
                                //     ),
                                //   ],
                                // ),
                              ],
                            ),
                            Container(
                              height: 1.h,
                              width: double.infinity,
                              color: AppColors.pinColor,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  AppAssets.notification,
                                  width: 20.w,
                                  height: 20.h,
                                  color: AppColors.textColor,
                                ),
                                SizedBox(
                                  width: 10.w,
                                ),
                                MyText(text: 'Notifications'.tr),
                                const Spacer(),
                                BlocBuilder(
                                  bloc: cubit,
                                  builder: (context, state) {
                                    return Switch(
                                        value: cubit.isSwitch,
                                        activeColor: AppColors.kPrimary,
                                        inactiveThumbColor: Colors.grey,
                                        onChanged: (value) {
                                          cubit.changeSwitch();
                                        });
                                  },
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: 450.h,
                        width: 350.w,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.r), color: AppColors.primaryColorLight),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            ProfileItem(
                                text: 'About us'.tr,
                                onTap: () {
                                  NamedNavigatorImpl.push(const AboutUsView());
                                }),
                            ProfileItem(
                                text: 'Frequently asked questions'.tr,
                                onTap: () {
                                  NamedNavigatorImpl.push(const QuestionView());
                                }),
                            ProfileItem(
                                text: 'Terms and Conditions'.tr,
                                onTap: () {
                                  NamedNavigatorImpl.push(const TermsView());
                                }),
                            ProfileItem(
                                text: 'Privacy policy'.tr,
                                onTap: () {
                                  NamedNavigatorImpl.push(const PrivacyView());
                                }),
                            BlocBuilder(
                              bloc: cubit,
                              builder: (context, state) {
                                return ProfileItem(
                                    text: 'Share the app'.tr,
                                    onTap: () {
                                      const String appLink = 'https://example.com/app'; // رابط التطبيق
                                      const String message = 'Check out this amazing app: $appLink'; // رسالة المشاركة

                                      Share.share(message);
                                    });
                              },
                            ),
                            ProfileItem(text: 'Rate the application on stores'.tr, onTap: () {}),
                            ProfileItem(
                                text: 'Contact us'.tr,
                                onTap: () {
                                  NamedNavigatorImpl.push(const ContactUsView());
                                }),
                            ProfileItem(text: 'Delete account'.tr, onTap: () {}),
                          ],
                        ),
                      ),
                      BlocConsumer<ProfileCubit, ProfileState>(
                        listener: (context, state) {
                          if (state is ProviderLogoutFailed) {
                            showErrorToast(context, errorMessage: state.error);
                          }
                          if (state is ProviderLogoutSuccess) {
                            showSuccessToast(context, successMessage: state.message);
                            NamedNavigatorImpl.push(const ProviderLoginView(), clean: true);
                          }
                        },
                        builder: (context, state) {
                          return GestureDetector(
                            onTap: () => cubit.logout(),
                            child: Container(
                              margin: EdgeInsetsDirectional.symmetric(vertical: 20.r),
                              height: 56.h,
                              width: 350.w,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10.r), color: AppColors.primaryColorLight),
                              child: Row(
                                children: [
                                  if (context.locale.languageCode == 'ar')
                                    const Icon(Icons.logout_sharp, color: AppColors.kPrimary)
                                  else
                                    Transform.flip(
                                      flipX: true,
                                      child: const Icon(Icons.logout_sharp, color: AppColors.kPrimary),
                                    ),
                                  SizedBox(width: 10.w),
                                  MyText(
                                    text: 'Log out'.tr,
                                    fontSize: 16.sp,
                                    color: AppColors.kPrimary,
                                  )
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
