// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import '../../../../../../common/loader/app_loader.dart';
// import '../../../../../../core/helpers/translation/all_translation.dart';
// import '../../../widgets/custom_app_bar.dart';
// import 'components/chat_item.dart';
// import 'cubit/chat_cubit.dart';
//
// class ChatView extends StatelessWidget {
//   const ChatView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           CustomAppBar(text: 'chats'.tr),
//           BlocBuilder<ChatCubit, ChatState>(
//             builder: (context, state) {
//               final cubit = ChatCubit.of(context);
//               return cubit.getAllChatsProviderModel != null
//                   ? Expanded(
//                       child: ListView.builder(
//                         physics: const BouncingScrollPhysics(),
//                         itemCount: cubit.getAllChatsProviderModel!.data!.length,
//                         itemBuilder: (context, index) {
//                           return ChatItem(
//                             chatData: cubit.getAllChatsProviderModel!.data![index],
//                             cubit: cubit,
//                           );
//                         },
//                       ),
//                     )
//                   : const Center(child: AppLoader());
//             },
//           )
//         ],
//       ),
//     );
//   }
// }
