// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../../../common/app_text.dart';
// import '../../../../core/consts/app_colors.dart';
// import '../../../../core/helpers/di/di.dart';
// import '../../../../core/helpers/extensions.dart';
// import '../../../../core/helpers/navigator/named_navigator_impl.dart';
// import '../../../../core/helpers/translation/all_translation.dart';
// import '../profile/profile_cubit.dart';
// import '../profile/profile_screen.dart';
//
// class NameHeader extends StatelessWidget {
//   const NameHeader({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => di<ProfileCubit>()..getProfile(),
//       child: BlocBuilder<ProfileCubit, ProfileState>(
//         builder: (context, state) {
//           final cubit = ProfileCubit.of(context);
//           return GestureDetector(
//             onTap: () => NamedNavigatorImpl.push(const ProfileScreen()),
//             child: Container(
//               width: double.infinity,
//               height: 84.h,
//               alignment: Alignment.center,
//               margin: const EdgeInsets.symmetric(horizontal: 16),
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               decoration: BoxDecoration(
//                 color: AppColors.primaryColorLight,
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Row(
//                 children: [
//                   const CircleAvatar(
//                     radius: 30,
//                     backgroundColor: AppColors.textColor,
//                     child: Center(child: Icon(Icons.person, size: 60, color: AppColors.kBlack)),
//                   ),
//                   12.sbW,
//                   Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       AppText(
//                         '${cubit.profileData!.fullName}',
//                         size: 18.sp,
//                         weight: FontWeight.w600,
//                         color: const Color(0xff235265),
//                       ),
//                       4.sbH,
//                       AppText('edit_profile'.tr, size: 14.sp, weight: FontWeight.w500, color: AppColors.textColor),
//                     ],
//                   ),
//                   const Spacer(),
//                   const Icon(Icons.arrow_forward_ios, color: AppColors.textColor),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
