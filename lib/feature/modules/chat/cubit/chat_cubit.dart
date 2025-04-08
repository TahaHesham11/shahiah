import 'dart:convert';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

import '../../../../core/consts/logger.dart';
import '../../../../core/consts/strings.dart';
import '../../../../core/helpers/di/di.dart';
import '../../../../core/helpers/network/repository/repository_imports.dart';
import '../../../../core/models/chat/get_all_message_response.dart';
import '../../../../core/models/chat/message.dart';
import '../../../../core/models/chat/show_chat_response.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatStates> {
  final Repository repo;
  ChatCubit(this.repo) : super(ChatInitialState());

  final TextEditingController messageController = TextEditingController();
  static ChatCubit of(context) => BlocProvider.of(context);
  String formatSmartDateTime(String inputDate) {
    final date = DateTime.parse(inputDate);
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return DateFormat('h:mm a').format(date); // اليوم: الوقت فقط
    } else if (difference.inDays == 1) {
      return 'Yesterday ${DateFormat('h:mm a').format(date)}'; // أمس
    } else if (difference.inDays < 7) {
      return DateFormat('EEEE, h:mm a').format(date); // الأسبوع: اسم اليوم
    } else {
      return DateFormat('dd MMM yyyy, h:mm a').format(date); // التاريخ الكامل
    }
  }

  GetAllMessageResponse? allMessageResponse;
  Future<void> getAllChats() async {
    emit(GetAllChatsLoadingState());
    final response = await repo.getAllChats();
    response.fold(
      (l) => emit(GetAllChatsErrorState(l.toString())),
      (r) {
        allMessageResponse = r;
        emit(GetAllChatsSuccessState());
      },
    );
  }

  ShowChatResponse? showChatModel;
  Future<void> showShat(String id) async {
    emit(ShowChatLoadingState());
    final response = await repo.showShat(id);
    response.fold(
      (l) => emit(ShowChatErrorState(l.toString())),
      (r) {
        showChatModel = r;
        emit(ShowChatSuccessState());
      },
    );
  }

  Future<void> sendMessage(String familyId, String id) async {
    emit(SendMessageLoadingState());
    final response = await repo.sendMessage(familyId: familyId, message: messageController.text);
    response.fold(
      (l) => emit(SendMessageErrorState(l.toString())),
      (r) {
        showShat(id);
        emit(SendMessageSuccessState());
      },
    );
  }

  PusherChannel? pusherChannel;
  void connectChatChannel(int chatId) async {
    try {
      pusherChannel?.unsubscribe();
      pusherChannel = await di<PusherChannelsFlutter>().subscribe(
        channelName: '${PusherConfig.chatChannelName}$chatId',
        onSubscriptionError: (e) => log('onSubscriptionError: $e'),
        onSubscriptionSucceeded: (d) => log('onSubscriptionSucceeded: $d'),
        onEvent: onEvent,
      );
      log(pusherChannel!.members.toString());
    } catch (e) {
      log('ERROR: $e');
    }
  }

  final List<Message> _message = <Message>[];
  List<Message> get message => _message;
  void onEvent(dynamic event) {
    // PrintLog.i(event);
    try {
      log('onEvent: $event');
      if (event.eventName == PusherConfig.chatEventName) {
        emit(GetChatInitial());
        final jsonData = json.decode(event.data);
        log('sssssssssss');
        _message.insert(0, Message.fromJson(jsonData['message']));
        log('bbbbbbbbbbb');
        emit(GetChatSuccess());
      }
    } catch (e) {
      PrintLog.e(e.toString());
    }
  }
}
