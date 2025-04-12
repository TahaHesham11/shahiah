// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
//
// import '../../../../common/app_text.dart';
// import '../../../../core/consts/app_colors.dart';
// import '../../../../core/helpers/extensions.dart';
// import '../../../../core/helpers/translation/all_translation.dart';
//
// class CustomCard extends StatelessWidget {
//   final List<Widget> children;
//   final String? title;
//   final String? image;
//
//   const CustomCard({super.key, required this.children, this.title, this.image});
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Container(
//         padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
//         decoration: BoxDecoration(
//           color: AppColors.primaryColorLight,
//           borderRadius: BorderRadius.circular(10),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 4),
//               child: Row(
//                 children: [
//                   if (image != null)
//                     SizedBox(
//                       width: 24,
//                       height: 24,
//                       child: SvgPicture.asset(
//                         image!,
//                         colorFilter: const ColorFilter.mode(AppColors.kPrimary, BlendMode.srcIn),
//                       ),
//                     ),
//                   8.sbW,
//                   if (title != null)
//                     AppText(
//                       title!.tr,
//                       size: 18.sp,
//                       weight: FontWeight.w600,
//                       color: AppColors.kPrimary,
//                     ),
//                 ],
//               ),
//             ),
//             8.sbH,
//             Column(
//                 children: children.map((e) {
//               return Column(
//                 children: [
//                   e,
//                   children.last != e ? const Divider(color: AppColors.textColor) : 0.sbH,
//                 ],
//               );
//             }).toList()),
//           ],
//         ),
//       ),
//     );
//   }
// }
