// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../../../../../core/helpers/navigator/named_navigator_impl.dart';
//
// import '../../../../../../common/loader/app_loader.dart';
// import '../../../../../../core/consts/app_colors.dart';
// import '../../../../../../core/helpers/translation/all_translation.dart';
// import '../../../widgets/my_text.dart';
// import '../chat/cubit/chat_cubit.dart';
// import 'components/chat_iser_item.dart';
//
// class ChatDetailsView extends StatefulWidget {
//   final String name;
//   final int userId;
//   const ChatDetailsView({super.key, required this.userId, required this.name});
//
//   @override
//   State<ChatDetailsView> createState() => _ChatDetailsViewState();
// }
//
// class _ChatDetailsViewState extends State<ChatDetailsView> {
//   final controller = TextEditingController();
//   @override
//   void initState() {
//     ChatCubit.of(context).initializePusher();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<ChatCubit, ChatState>(
//       listener: (context, state) {},
//       builder: (context, state) {
//         final cubit = ChatCubit.of(context);
//         return Scaffold(
//           floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
//           bottomSheet: Container(
//             padding: EdgeInsetsDirectional.symmetric(horizontal: 10.r),
//             margin: EdgeInsetsDirectional.only(bottom: 10.r, start: 10.r, end: 10.r),
//             decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(40.r),
//                 boxShadow: [BoxShadow(color: AppColors.textColor, blurRadius: 10.r)],
//                 color: Colors.white,
//                 border: Border.all(color: Colors.white)),
//             height: 70.h,
//             child: Row(
//               children: [
//                 const Icon(
//                   Icons.face,
//                 ),
//                 SizedBox(
//                   width: 5.w,
//                 ),
//                 Expanded(
//                   child: TextFormField(
//                     controller: cubit.messageController,
//                     keyboardType: TextInputType.text,
//                     decoration: InputDecoration(
//                       hintText: 'New Message'.tr,
//                       hintStyle: TextStyle(
//                         color: AppColors.textColor,
//                         fontSize: 15.sp,
//                         fontWeight: FontWeight.w400,
//                       ),
//                       border: InputBorder.none,
//                     ),
//                   ),
//                 ),
//                 CircleAvatar(
//                     radius: 25.r,
//                     backgroundColor: AppColors.kPrimary,
//                     child: IconButton(
//                       icon: const Icon(Icons.send),
//                       color: Colors.white,
//                       onPressed: () {
//                         cubit.sendMessage(userId: widget.userId);
//                       },
//                     ))
//               ],
//             ),
//           ),
//           body: SingleChildScrollView(
//             child: Column(
//               children: [
//                 Container(
//                   height: 123.h,
//                   width: double.infinity,
//                   decoration: const BoxDecoration(color: AppColors.kPrimary),
//                   child: Row(
//                     children: [
//                       IconButton(
//                         onPressed: () {
//                           NamedNavigatorImpl.pop();
//                         },
//                         icon: const Icon(
//                           Icons.arrow_back,
//                           color: AppColors.kWhite,
//                         ),
//                       ),
//                       const MyText(
//                         text: 'family name',
//                         color: AppColors.kWhite,
//                         fontSize: 18,
//                       ),
//                     ],
//                   ),
//                 ),
//                 BlocBuilder<ChatCubit, ChatState>(
//                   builder: (context, state) {
//                     return cubit.getOneChatsProviderModel != null
//                         ? Padding(
//                             padding: EdgeInsets.only(bottom: 100.0.r),
//                             child: ListView.builder(
//                               controller: cubit.scrollController,
//                               physics: const NeverScrollableScrollPhysics(),
//                               shrinkWrap: true,
//                               itemCount: cubit.messages!.length,
//                               itemBuilder: (context, index) {
//                                 return ChatUserItem(
//                                   message: cubit.messages![index],
//                                   senderType: cubit.senderTypeList![index],
//                                 );
//                               },
//                             ),
//                           )
//                         : const Center(child: AppLoader());
//                   },
//                 )
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
