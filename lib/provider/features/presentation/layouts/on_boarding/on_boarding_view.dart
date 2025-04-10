// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../../../../core/helpers/navigator/named_navigator_impl.dart';
// import '../../../../../feature/user/splash/cubit/onboarding/on_boarding_cubit.dart';
// import '../../../../core/app_images.dart';
// import '../../widgets/my_text.dart';
// import 'components/item_onboarding.dart';
// import 'cubit/on_boarding_cubit.dart';
//
// class OnBoardingView extends StatelessWidget {
//   const OnBoardingView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => OnBoardingCubit(),
//       child: BlocConsumer<OnBoardingCubit, OnBoardingState>(
//         listener: (context, state) {},
//         builder: (context, state) {
//           final cubit = OnBoardingCubit.of(context);
//           return Scaffold(
//             body: PageView.builder(
//               controller: cubit.boardController,
//               onPageChanged: cubit.onPageChanged,
//               itemBuilder: (context, index) {
//                 return Stack(
//                   alignment: AlignmentDirectional.bottomCenter,
//                   children: [
//                     Positioned.fill(
//                       child: Image.asset(
//                         AppAssets.onBoarding,
//                         fit: BoxFit.cover,
//                       ),
//                     ),
//                     Positioned(
//                       bottom: 0,
//                       child: Container(
//                         width: 375.w,
//                         height: 301.h,
//                         decoration: BoxDecoration(
//                           color: AppColors.kWhite,
//                           borderRadius: BorderRadius.only(
//                             topRight: Radius.circular(50.r),
//                             topLeft: Radius.circular(50.r),
//                           ),
//                         ),
//                         child: const ItemOnBoarding(),
//                       ),
//                     ),
//                     Positioned(
//                       top: 30.h,
//                       left: 15.w,
//                       child: Row(
//                         children: [
//                           IconButton(
//                             onPressed: () {
//                               NamedNavigatorImpl.push(const LayoutScreen());
//                             },
//                             icon: Icon(
//                               Icons.arrow_back_ios_new_outlined,
//                               color: AppColors.kWhite,
//                             ),
//                           ),
//                           MyText(
//                             text: 'Skip'.tr,
//                             color: AppColors.kWhite,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 );
//               },
//               itemCount: 3,
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
