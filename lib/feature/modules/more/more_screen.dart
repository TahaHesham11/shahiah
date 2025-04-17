part of 'more_imports.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<String>(
      stream: mainAppBloc.langStream,
      builder: (context, lang) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: AppColors.kPrimary,
            title: AppText('More'.tr, weight: FontWeight.w400, size: 18, color: AppColors.kWhite),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.primaryColorLight,
                borderRadius: BorderRadius.all(Radius.circular(20.r)),
              ),
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
              child: Column(
                children: [
                  // MoreItemRow(
                  //   label: 'Change Language'.tr,
                  //   // label: '${'language'.tr} : ${mainAppBloc.lang.value == 'en' ? 'English' : 'عربي'}',
                  //   onItemTap: () {
                  //     BottomSheetHelper.gShowModalBottomSheet(
                  //       context: context,
                  //       maxHeight: context.height / 3.5,
                  //       content: const ChangeLanguageBottomSheet(),
                  //     );
                  //   },
                  // ),
                  // MoreItemRow(
                  //   label: 'notifications'.tr,
                  //   onItemTap: () {
                  //     BottomSheetHelper.gShowModalBottomSheet(
                  //       context: context,
                  //       content: const ChangeNotificationsBottomSheet(),
                  //     );
                  //   },
                  // ),

                  MoreItemRow(
                    label: 'who_we_are'.tr,
                    onItemTap: () => NamedNavigatorImpl.push(const StaticPagesScreen(page: SettingsStatus.about_us)),
                  ),
                  MoreItemRow(
                    label: 'FAQs'.tr,
                    onItemTap: () => NamedNavigatorImpl.push(const Faqs()),
                  ),
                  MoreItemRow(
                    label: 'Terms & Conditions'.tr,
                    onItemTap: () => NamedNavigatorImpl.push(const StaticPagesScreen(page: SettingsStatus.terms)),
                  ),
                  MoreItemRow(
                    label: 'Privacy Policy'.tr,
                    onItemTap: () => NamedNavigatorImpl.push(const StaticPagesScreen(page: SettingsStatus.privacy)),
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
                  MoreItemRow(
                    label: 'rate app on store'.tr,
                    onItemTap: () {
                      /// todo: urlLunch to store with platForm
                    },
                  ),
                  MoreItemRow(
                    label: 'Contact Us'.tr,
                    onItemTap: () => NamedNavigatorImpl.push(const ContactUsScreen()),
                  ),
                  MoreItemRow(
                    label: 'Change Password'.tr,
                    onItemTap: () => NamedNavigatorImpl.push(const ResetPasswordView()),
                  ),

                  const LogOutBtn(),
                  5.sbH,
                  const DeleteAccountBtn(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
