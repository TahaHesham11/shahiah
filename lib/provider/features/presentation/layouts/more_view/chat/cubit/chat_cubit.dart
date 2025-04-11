// import 'dart:convert';
// import 'dart:developer';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:intl/intl.dart';
// import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';
// import '../../../../../data/models/provider/chat/get_all_chat_provider_model.dart';
// import '../../../../../data/models/provider/chat/send_message_provider_model.dart';
//
// import '../../../../../../../core/helpers/di/di.dart';
// import '../../../../../../../core/helpers/network/repository/repository_imports.dart';
// import '../../../../../data/models/provider/chat/get_one_chat_provider_model.dart';
// import '../pusher/pusher_handler.dart';
//
// part 'chat_state.dart';
//
// class ChatCubit extends Cubit<ChatState> {
//   ChatCubit() : super(ChatInitial());
//
//   static ChatCubit of(context) => BlocProvider.of(context);
//   final messageController = TextEditingController();
//   String formatSmartDateTime(String inputDate) {
//     final date = DateTime.parse(inputDate);
//     final now = DateTime.now();
//     final difference = now.difference(date);
//
//     if (difference.inDays == 0) {
//       return DateFormat('h:mm a').format(date);
//     } else if (difference.inDays == 1) {
//       return 'Yesterday ${DateFormat('h:mm a').format(date)}';
//     } else if (difference.inDays < 7) {
//       return DateFormat('EEEE, h:mm a').format(date);
//     } else {
//       return DateFormat('dd MMM yyyy, h:mm a').format(date);
//     }
//   }
//
//   late PusherConfig pusherConfig;
//
//   void initializePusher() async {
//     log('Initializing Pusher...');
//     pusherConfig = PusherConfig();
//     pusherConfig.initPusher(channelName: 'private-chat. {CacheHelper.getData(key: chat_id)}', onEvent);
//   }
//
//   String? msg;
//   String? senderType;
//   String? createdTime;
//   onEvent(PusherEvent event) {
//     log('===');
//
//     log('Received event: ${event.eventName}');
//     log('Event data: ${event.data}');
//     log('5555555555');
//
//     if (event.eventName == 'App\\Events\\MessageSent') {
//       log('0000');
//       final decodedData = json.decode(event.data);
//       log('11111111111111111$decodedData');
//
//       if (decodedData.containsKey('message')) {
//         final receivedMessage = decodedData['message'];
//         final receivedSenderType = decodedData['sender_type']; // ✅ التصحيح هنا
//         log('22222222222222222');
//
//         // تحديث القائمة فورًا
//         messages!.add(receivedMessage);
//         log('333333333333');
//
//         senderTypeList!.add(receivedSenderType);
//         log('444444444444444444444');
//
//         createdTimeList!.add(decodedData['created_at']); // استخدم created_at بدلًا من sender_type
//
//         log('New message: $receivedMessage from sender type: $receivedSenderType');
//
//         emit(UseMessage());
//         animateListToTheEnd();
//       }
//     }
//   }
//
//   List<String>? messages = [];
//   List<String>? senderTypeList;
//   List<String>? createdTimeList;
//
//   void useMessage() {
//     messages!.add(msg!);
//     log('MSGGGGGGGGGGGGGGGGGGGGGGGGGGGGG///////////////----------');
//     log(messages.toString());
//     senderTypeList!.add(senderType!);
//     createdTimeList!.add(createdTime!);
//     emit(UseMessage());
//     log('//');
//   }
//
//   GetAllChatsProviderModel? getAllChatsProviderModel;
//   Future<void> getAllChat() async {
//     emit(GetAllChatLoading());
//
//     final response = await di<UserRepository>().getAllChat();
//     response.fold(
//       (errorMessage) => emit(GetAllChatError()),
//       (signInModel) async {
//         getAllChatsProviderModel = signInModel;
//
//         emit(GetAllChatSuccess());
//       },
//     );
//   }
//
//   GetOneChatsProviderModel? getOneChatsProviderModel;
//   Future<void> getOneChat({required int id}) async {
//     emit(GetOneChatLoading());
//
//     final response = await di<UserRepository>().getOneChat(id: id);
//     response.fold(
//       (errorMessage) => emit(GetOneChatError()),
//       (signInModel) async {
//         getOneChatsProviderModel = signInModel;
//
//         messages = getOneChatsProviderModel!.data!.messages!.map((e) => e.message!).toList();
//
//         senderTypeList = getOneChatsProviderModel!.data!.messages!.map((e) => e.sender!).toList();
//
//         createdTimeList = getOneChatsProviderModel!.data!.messages!.map((e) => e.createdAt!).toList();
//         emit(GetOneChatSuccess());
//       },
//     );
//   }
//
//   SendMessageProviderModel? sendMessageProviderModel;
//   Future<void> sendMessage({required int userId}) async {
//     emit(SendChatLoading());
//
//     final response = await di<UserRepository>().sendMessage(userId: userId, message: messageController.text);
//     response.fold(
//       (errorMessage) => emit(SendChatError()),
//       (signInModel) async {
//         log('////////////***********');
//
//         messages = [
//           ...?messages,
//         ];
//         log('////////////***********');
//         senderTypeList = [...?senderTypeList, 'seller'];
//         log('MMMMMMEEEEEESSSSSSSSage$messages');
//         animateListToTheEnd();
//         getAllChat();
//         sendMessageProviderModel = signInModel;
//         messageController.clear();
//         emit(SendChatSuccess());
//       },
//     );
//   }
//
//   ScrollController scrollController = ScrollController();
//   animateListToTheEnd({int time = 500}) {
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (scrollController.hasClients && messages!.isNotEmpty) {
//         scrollController.animateTo(
//           scrollController.position.maxScrollExtent,
//           duration: Duration(milliseconds: time),
//           curve: Curves.easeInOut,
//         );
//       }
//     });
//   }
// }
