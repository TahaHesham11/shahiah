import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/helpers/translation/all_translation.dart';
import 'package:share_plus/share_plus.dart';

import '../../../change_language_bottom_sheet.dart';
import '../../../common/bottom_sheet_helper.dart';
import '../../../core/consts/app_colors.dart';
import '../../../core/consts/strings.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../core/helpers/translation/main_app_bloc.dart';
import 'pages/contact_us/contact_us.dart';
import 'pages/faqs/faqs.dart';
import 'pages/static_pages/cubit/static_pages_cubit.dart';
import 'pages/static_pages/static_pages.dart';
import 'widgets/custom_card.dart';
import 'widgets/logout_btn.dart';
import 'widgets/more_item.dart';
import 'widgets/name_header.dart';
import 'widgets/notifications_sheet.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<String>(
      stream: mainAppBloc.langStream,
      builder: (context, lang) {
        return SingleChildScrollView(
          padding: EdgeInsets.only(bottom: 120.h),
          child: Column(
            children: [
              11.sbH,
              const NameHeader(),
              5.sbH,
              CustomCard(
                title: 'settings',
                image: AppImages.settings,
                children: [
                  MoreItemRow(
                    label: 'Change Language'.tr(),
                    // label: '${'language'.tr()} : ${mainAppBloc.lang.value == 'en' ? 'English' : 'عربي'}',
                    onItemTap: () {
                      BottomSheetHelper.gShowModalBottomSheet(
                        context: context,
                        maxHeight: context.height / 3.5,
                        content: const ChangeLanguageBottomSheet(),
                      );
                    },
                  ),
                  MoreItemRow(
                    label: 'notifications'.tr(),
                    onItemTap: () {
                      BottomSheetHelper.gShowModalBottomSheet(
                        context: context,
                        content: const ChangeNotificationsBottomSheet(),
                      );
                    },
                  ),
                ],
              ),
              5.sbH,
              CustomCard(
                children: [
                  MoreItemRow(
                    label: 'who_we_are'.tr(),
                    onItemTap: () => NamedNavigatorImpl.push(const StaticPagesScreen(page: StaticPages.about)),
                  ),
                  MoreItemRow(
                    label: 'FAQs'.tr(),
                    onItemTap: () => NamedNavigatorImpl.push(const Faqs()),
                  ),
                  MoreItemRow(
                    label: 'share app'.tr(),
                    onItemTap: () async {
                      final box = context.findRenderObject() as RenderBox?;

                      await Share.shareUri(
                        Uri.parse(AppStrings.baseUrl),
                        sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
                      );
                    },
                  ),
                  MoreItemRow(
                    label: 'Terms & Conditions'.tr(),
                    onItemTap: () => NamedNavigatorImpl.push(const StaticPagesScreen(page: StaticPages.terms)),
                  ),
                  MoreItemRow(
                    label: 'Privacy Policy'.tr(),
                    onItemTap: () => NamedNavigatorImpl.push(const StaticPagesScreen(page: StaticPages.privacy)),
                  ),
                  MoreItemRow(
                    label: 'Contact Us'.tr(),
                    onItemTap: () => NamedNavigatorImpl.push(const ContactUsScreen()),
                  ),
                ],
              ),
              5.sbH,
              const CustomCard(children: [LogOutBtn()]),
              5.sbH,
              const CustomCard(children: [DeleteAccountBtn()]),
            ],
          ),
        );
      },
    );
  }
}
