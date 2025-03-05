// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:shahia/core/helpers/translation/all_translation.dart';
//
// import '../../../../common/app_text.dart';
// import '../../../../common/btn/custom_btn.dart';
// import '../../../../core/consts/app_colors.dart';
// import '../../../../core/helpers/di/di.dart';
// import '../../../../core/helpers/extensions.dart';
// import '../../../../core/helpers/navigator/named_navigator_impl.dart';
// import '../../../splash/splash_screen.dart';
// import '../profile/profile_cubit.dart';
//
// class LanguageBottomSheet extends StatefulWidget {
//   const LanguageBottomSheet({super.key});
//
//   @override
//   State<LanguageBottomSheet> createState() => _LanguageBottomSheetState();
// }
//
// class _LanguageBottomSheetState extends State<LanguageBottomSheet> {
//   bool isEnglish = true;
//   @override
//   void initState() {
//     super.initState();
//     isEnglish = NamedNavigatorImpl.context.locale.languageCode == 'en';
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.only(left: 16, right: 16, bottom: 32),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           16.sbH,
//           AppText('select_language'.tr(), size: 18.sp, weight: FontWeight.w600, color: AppColors.kPrimary),
//           16.sbH,
//           LanguageItem(label: 'English', onTap: () => setState(() => isEnglish = true), value: isEnglish),
//           LanguageItem(label: 'عربي', onTap: () => setState(() => isEnglish = false), value: isEnglish),
//           const Spacer(),
//           CustomBtn(
//             text: 'save_changes'.tr(),
//             onPressed: () {
//               di<ProfileCubit>().changeLang(isEnglish ? 'en' : 'ar').whenComplete(() {
//                 if (context.mounted) {
//                   context.setLocale(Locale(isEnglish ? 'en' : 'ar'));
//                   NamedNavigatorImpl.pop();
//                   NamedNavigatorImpl.push(const SplashScreen(), replace: true);
//                 }
//               });
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class LanguageItem extends StatelessWidget {
//   final String label;
//   final VoidCallback onTap;
//   final bool value;
//
//   const LanguageItem({super.key, required this.label, required this.onTap, required this.value});
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       child: Padding(
//         padding: const EdgeInsets.symmetric(vertical: 8),
//         child: Row(
//           children: [
//             Radio(
//               value: label,
//               groupValue: value ? 'English' : 'عربي',
//               onChanged: (value) => onTap(),
//             ),
//             AppText(label, size: 16.sp, weight: FontWeight.w500, color: AppColors.kPrimary),
//           ],
//         ),
//       ),
//     );
//   }
// }
