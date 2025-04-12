// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../../../common/app_text.dart';
// import '../../../../common/btn/custom_btn.dart';
// import '../../../../core/consts/app_colors.dart';
// import '../../../../core/helpers/extensions.dart';
// import '../../../../core/helpers/navigator/named_navigator_impl.dart';
// import '../../../../core/helpers/translation/all_translation.dart';
//
// class ChangeNotificationsBottomSheet extends StatefulWidget {
//   const ChangeNotificationsBottomSheet({super.key});
//
//   @override
//   State<ChangeNotificationsBottomSheet> createState() => _ChangeNotificationsBottomSheetState();
// }
//
// class _ChangeNotificationsBottomSheetState extends State<ChangeNotificationsBottomSheet> {
//   bool isSelected = true;
//   @override
//   void initState() {
//     super.initState();
//     // isSelected = value from user data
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
//           AppText('change_notification_state'.tr, size: 18.sp, weight: FontWeight.w600, color: AppColors.kPrimary),
//           16.sbH,
//           Notification(
//             label: 'active'.tr,
//             onTap: () => setState(() => isSelected = true),
//             value: isSelected,
//           ),
//           Notification(
//             label: 'disable'.tr,
//             onTap: () => setState(() => isSelected = false),
//             value: !isSelected,
//           ),
//           const Spacer(),
//           CustomBtn(
//             text: 'save'.tr,
//             onPressed: () {
//               NamedNavigatorImpl.pop();
//               setState(() => isSelected = !isSelected);
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class Notification extends StatelessWidget {
//   final String label;
//   final VoidCallback onTap;
//   final bool value;
//
//   const Notification({super.key, required this.label, required this.onTap, required this.value});
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       child: Padding(
//         padding: const EdgeInsets.symmetric(vertical: 8),
//         child: Row(
//           children: [
//             GestureDetector(onTap: onTap, child: _customRadioBtn(value)),
//             8.sbW,
//             AppText(label, size: 16.sp, weight: FontWeight.w500, color: AppColors.kPrimary),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// Widget _customRadioBtn(bool value) {
//   return Container(
//     width: 24.w,
//     height: 24.w,
//     decoration: BoxDecoration(
//       shape: BoxShape.circle,
//       border: Border.all(color: AppColors.kPrimary, width: 2),
//       color: Colors.white,
//     ),
//     child: value
//         ? Center(
//             child: Container(
//               width: 14.w,
//               height: 14.w,
//               decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
//               child: Center(
//                 child: Container(
//                   width: 14.w,
//                   height: 14.w,
//                   decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.kPrimary),
//                 ),
//               ),
//             ),
//           )
//         : null,
//   );
// }
