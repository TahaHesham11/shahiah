// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../../../../../../core/consts/app_colors.dart';
// import '../../../../../../../core/helpers/navigator/named_navigator_impl.dart';
// import '../../../../../data/models/provider/chat/get_all_chat_provider_model.dart';
// import '../../../../widgets/my_text.dart';
// import '../../chat_details/chat_details_view.dart';
// import '../cubit/chat_cubit.dart';
//
// class ChatItem extends StatelessWidget {
//   final ChatData chatData;
//   final ChatCubit cubit;
//   const ChatItem({super.key, required this.chatData, required this.cubit});
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () async {
//         await cubit.getOneChat(id: chatData.id!);
//
//         NamedNavigatorImpl.push(ChatDetailsView(userId: chatData.userId!, name: chatData.user!));
//
//         // CacheHelper.saveData(key: 'chat_id', value: chatData.id);
//         // CacheHelper.getData(key: 'chat_id');
//         // log(CacheHelper.getData(key: 'chat_id'));
//       },
//       child: Padding(
//         padding: EdgeInsets.all(15.0.r),
//         child: Column(
//           children: [
//             Row(
//               children: [
//                 CircleAvatar(radius: 40.r, child: Image.asset(AppImages.imageFamily)),
//                 Expanded(
//                   flex: 3,
//                   child: Padding(
//                     padding: EdgeInsetsDirectional.only(start: 10.0.r),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         MyText(
//                           text: chatData.user!,
//                           color: AppColors.kBlack,
//                           fontSize: 16.sp,
//                           fontWeight: FontWeight.w600,
//                         ),
//                         MyText(
//                           text: chatData.lastMessage!.message!,
//                           color: AppColors.textColor,
//                           fontSize: 11.sp,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 Expanded(
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       MyText(
//                         text: cubit.formatSmartDateTime(chatData.lastMessage!.createdAt!),
//                         color: AppColors.kBlack,
//                         fontSize: 10.sp,
//                         textAlign: TextAlign.center,
//                       ),
//                       Container(
//                         width: 34.w,
//                         height: 20.h,
//                         decoration: BoxDecoration(color: AppColors.kPrimary, borderRadius: BorderRadius.circular(5.r)),
//                         child: Center(
//                           child: MyText(
//                             text: chatData.unreadMessagesCount.toString(),
//                             color: AppColors.kWhite,
//                           ),
//                         ),
//                       )
//                     ],
//                   ),
//                 )
//               ],
//             ),
//             Container(
//               margin: EdgeInsetsDirectional.only(top: 5.r),
//               height: 1.h,
//               width: double.infinity,
//               color: AppColors.textColor,
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
