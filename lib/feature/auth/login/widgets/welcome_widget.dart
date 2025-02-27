part of '../login_imports.dart';

class WelcomeWidget extends StatelessWidget {
  const WelcomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppText(
            'Log in to your account'.tr(),
            textAlign: TextAlign.center,
            color: AppColors.kBlack,
            weight: FontWeight.w400,
            size: 24,
          ),
          // 8.sbH,
          AppText(
            'Welcome back please enter your mobile number'.tr(),
            textAlign: TextAlign.center,
            color: AppColors.textColor,
            weight: FontWeight.w400,
            maxLines: 2,
            size: 16,
          ),
          // (context.height * 0.2).sbH,
        ],
      ),
    );
  }
}
