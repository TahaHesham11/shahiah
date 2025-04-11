// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../../../../../../core/consts/app_colors.dart';
//
// import '../../../../widgets/my_text.dart';
//
// class ChatUserItem extends StatelessWidget {
//   final String senderType;
//   final String message;
//   const ChatUserItem({super.key, required this.senderType, required this.message});
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.all(8.0.r),
//       child: Column(
//         crossAxisAlignment: senderType == 'family 01' ? CrossAxisAlignment.start : CrossAxisAlignment.end,
//         children: [
//           Container(
//             padding: EdgeInsetsDirectional.all(5.r),
//             height: 70.h,
//             width: 250.w,
//             margin: senderType == 'family 01' ? EdgeInsets.only(right: 10.r) : EdgeInsets.only(left: 10.r),
//             decoration: BoxDecoration(
//               border: Border.all(color: AppColors.kPrimary),
//               borderRadius: senderType == 'family 01'
//                   ? BorderRadius.only(
//                       bottomRight: Radius.circular(40.r),
//                       topLeft: Radius.circular(20.r),
//                       bottomLeft: Radius.circular(20.r),
//                     )
//                   : BorderRadius.only(
//                       bottomLeft: Radius.circular(40.r),
//                       topRight: Radius.circular(20.r),
//                       bottomRight: Radius.circular(20.r),
//                     ),
//               color: senderType == 'family 01' ? AppColors.kPrimary : Colors.white,
//             ),
//             child: MyText(
//                 padding: EdgeInsetsDirectional.all(5.r),
//                 color: senderType == 'family 01' ? Colors.white : AppColors.kPrimary,
//                 text: message),
//           ),
//
//           // Container(
//           //   margin: senderType=='User' ?  EdgeInsets.only(right: 200.r, top: 10.r, bottom: 10.r) : EdgeInsets.only(left: 200.r, top: 10.r, bottom: 10.r),
//           //   child: Text(
//           //     createdTime,
//           //     style: TextStyle(
//           //       fontSize: 12.sp,
//           //       fontWeight: FontWeight.w300,
//           //       color: const Color(0xff565656),
//           //     ),
//           //   ),
//           // ),
//         ],
//       ),
//     );
//   }
// }
