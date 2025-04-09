// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../../../common/app_text.dart';
// import '../../../../core/consts/app_colors.dart';
// import '../../../../core/helpers/local/user_preferences/user_preferences_helper.dart';
//
import '../../../../core/helpers/local/user_preferences/user_preferences_helper.dart';

String? isMe = UserPreferencesHelper().getUserPreference()?.user?.id.toString();
//
// class ChatUserItem extends StatelessWidget {
//   final String senderId;
//   final String message;
//   const ChatUserItem({super.key, required this.senderId, required this.message});
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.all(8.r),
//       child: Column(
//         crossAxisAlignment: senderId == isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
//         children: [
//           Container(
//             padding: EdgeInsetsDirectional.all(5.r),
//             height: 70.h,
//             width: 250.w,
//             margin: senderId == isMe ? EdgeInsets.only(right: 10.r) : EdgeInsets.only(left: 10.r),
//             decoration: BoxDecoration(
//               border: Border.all(color: AppColors.kPrimary),
//               borderRadius: senderId == isMe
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
//               color: senderId == isMe ? AppColors.kPrimary : Colors.white,
//             ),
//             child: Padding(
//               padding: EdgeInsetsDirectional.all(5.r),
//               child: AppText(message, color: senderId == isMe ? Colors.white : AppColors.kPrimary),
//             ),
//           ),
//
//           // Container(
//           //   margin: senderId=='User' ?  EdgeInsets.only(right: 200.r, top: 10.r, bottom: 10.r) : EdgeInsets.only(left: 200.r, top: 10.r, bottom: 10.r),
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
