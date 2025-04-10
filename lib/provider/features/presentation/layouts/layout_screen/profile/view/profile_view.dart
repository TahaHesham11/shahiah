import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shahiah/core/app_color.dart';
import 'package:shahiah/core/app_images.dart';
import 'package:shahiah/core/core_nav.dart';
import 'package:shahiah/features/data/date_source/local/cache_helper.dart';
import 'package:shahiah/features/presentation/layouts/auth/login/login_view.dart';
import 'package:shahiah/features/presentation/layouts/layout_screen/profile/components/profile_item.dart';
import 'package:shahiah/features/presentation/layouts/layout_screen/profile/cubit/profile_cubit.dart';
import 'package:shahiah/features/presentation/layouts/more_view/about_us/about_us_view.dart';
import 'package:shahiah/features/presentation/layouts/more_view/account_data/account_data_view.dart';
import 'package:shahiah/features/presentation/layouts/more_view/account_data/cubit/account_data_cubit.dart';
import 'package:shahiah/features/presentation/layouts/more_view/contact_us/contact_us_view.dart';
import 'package:shahiah/features/presentation/layouts/more_view/privacy/privacy_view.dart';
import 'package:shahiah/features/presentation/layouts/more_view/question/question_view.dart';
import 'package:shahiah/features/presentation/layouts/more_view/terms/terms_view.dart';
import 'package:shahiah/features/presentation/widgets/custom_app_bar.dart';
import 'package:shahiah/features/presentation/widgets/my_text.dart';
import 'package:shahiah/translation/all_translation.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../core/my_loader.dart';
import '../../../../../../core/show_toast.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Builder(builder: (context) {
        final cubit = ProfileCubit.get(context);
        return SingleChildScrollView(
          child: Column(
            children: [
              CustomAppBar(
                text: 'More'.tr,
                isBack: true,
              ),
              Padding(
                padding: EdgeInsets.all(25.0.r),
                child: Column(
                  children: [
                    BlocBuilder<AccountDataCubit, AccountDataState>(
                      builder: (context, state) {
                        final cubit = AccountDataCubit.get(context);
                        return AccountDataCubit.get(context).getProfileProviderModel != null
                            ? GestureDetector(
                                onTap: () {
                                  CoreNav.push(const AccountDataView());
                                },
                                child: Container(
                                  width: 350.w,
                                  height: 84.h,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10.r), color: AppColor.colorProfile),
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
                                            color: AppColor.myColor,
                                          ),
                                          MyText(
                                            text: cubit.getProfileProviderModel!.data!.family!.name!,
                                            color: AppColor.myGrey,
                                          ),
                                        ],
                                      ),
                                      const Spacer(),
                                      IconButton(onPressed: () {}, icon: const Icon(Icons.arrow_forward_ios_sharp))
                                    ],
                                  ),
                                ),
                              )
                            : const AppLoader();
                      },
                    ),
                    Container(
                      margin: EdgeInsetsDirectional.symmetric(vertical: 20.r),
                      height: 235.h,
                      width: 350.w,
                      decoration:
                          BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColor.colorProfile),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.settings,
                                color: AppColor.myColor,
                              ),
                              SizedBox(
                                width: 10.w,
                              ),
                              MyText(
                                text: 'Settings'.tr,
                                color: AppColor.myColor,
                              )
                            ],
                          ),
                          Container(
                            height: 1.h,
                            width: double.infinity,
                            color: AppColor.pinColor,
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
                            color: AppColor.pinColor,
                          ),
                          Row(
                            children: [
                              Image.asset(
                                AppAssets.notification,
                                width: 20.w,
                                height: 20.h,
                                color: AppColor.myGrey,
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
                                      activeColor: AppColor.myColor,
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
                      decoration:
                          BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColor.colorProfile),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          ProfileItem(
                              text: 'About us'.tr,
                              onTap: () {
                                CoreNav.push(const AboutUsView());
                              }),
                          ProfileItem(
                              text: 'Frequently asked questions'.tr,
                              onTap: () {
                                CoreNav.push(const QuestionView());
                              }),
                          ProfileItem(
                              text: 'Terms and Conditions'.tr,
                              onTap: () {
                                CoreNav.push(const TermsView());
                              }),
                          ProfileItem(
                              text: 'Privacy policy'.tr,
                              onTap: () {
                                CoreNav.push(const PrivacyView());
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
                                CoreNav.push(const ContactUsView());
                              }),
                          ProfileItem(text: 'Delete account'.tr, onTap: () {}),
                        ],
                      ),
                    ),
                    BlocConsumer<ProfileCubit, ProfileState>(
                      listener: (context, state) {
                        if (state is ProviderLogoutFailed) {
                          showErrorToast(context, errorMessage: state.errMessage);
                        }
                        if (state is ProviderLogoutSuccess) {
                          final cubit = ProfileCubit.get(context);
                          showSuccessToast(context, successMessage: cubit.logoutProviderModel!.message);

                          CoreNav.pushReplacement(const ProviderLoginView());
                        }
                      },
                      builder: (context, state) {
                        return GestureDetector(
                          onTap: () {
                            cubit.logout();
                          },
                          child: Container(
                            margin: EdgeInsetsDirectional.symmetric(vertical: 20.r),
                            height: 56.h,
                            width: 350.w,
                            decoration:
                                BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColor.colorProfile),
                            child: Row(
                              children: [
                                CacheHelper.getData(key: 'lang') == 'ar'
                                    ? Icon(Icons.logout_sharp, color: AppColor.myColor)
                                    : Transform.flip(
                                        flipX: true,
                                        child: Icon(Icons.logout_sharp, color: AppColor.myColor),
                                      ),
                                SizedBox(
                                  width: 10.w,
                                ),
                                MyText(
                                  text: 'Log out'.tr,
                                  fontSize: 16.sp,
                                  color: AppColor.myColor,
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
      }),
    );
  }
}
