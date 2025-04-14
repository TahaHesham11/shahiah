part of '../login_imports.dart';

class WelcomeWidget extends StatelessWidget {
  const WelcomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: 12.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppText('Log in to your account'.tr, color: AppColors.kBlack, weight: FontWeight.w400, size: 24.sp),
          AppText(
            'Welcome back please enter your mobile number'.tr,
            textAlign: TextAlign.center,
            color: AppColors.textColor,
            weight: FontWeight.w400,
            maxLines: 2,
            size: 16.sp,
          ),
          // (context.height * 0.2).sbH,
        ],
      ),
    );
  }
}
