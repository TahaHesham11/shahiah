import 'dart:convert';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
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
  ChatCubit(this.repo) : super(ChatInitialState());

  final Repository repo;
  static ChatCubit of(BuildContext context) => BlocProvider.of(context);

  final TextEditingController messageController = TextEditingController();
  List<Message> get message => showChatModel?.data?.messages ?? [];

  GetAllMessageResponse? allMessageResponse;
  ShowChatResponse? showChatModel;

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

  PusherChannel? pusherChannel;

  Future<void> initPusher() async {
    try {
      await pusherClient.init(
        apiKey: PusherConfig.apiKey,
        cluster: PusherConfig.cluster,
        onError: (message, code, error) => log('Pusher error: $message'),
        onSubscriptionSucceeded: (channelName, data) => log('Subscribed: $channelName'),
      );
      await pusherClient.connect();
    } catch (e) {
      log('Pusher init error: $e');
    }
  }

  void connectChatChannel(int chatId) async {
    pusherChannel?.unsubscribe();
    print('x' * 100);
    print(chatId);
    print('x' * 100);
    try {
      pusherChannel = await pusherClient.subscribe(
        channelName: '${PusherConfig.chatChannelName}$chatId',
        onEvent: (event) => onEvent(event as PusherEvent),
        onSubscriptionError: (err) => PrintLog.e('Subscription error: $err'),
        onSubscriptionSucceeded: (data) => PrintLog.i('Subscribed successfully'),
      );
    } catch (e) {
      log('connectChatChannel error: $e');
    }
  }

  void onEvent(PusherEvent event) {
    print('a' * 100);
    try {
      if (event.eventName == 'new-message') {
        final data = json.decode(event.data ?? '{}');
        final newMessage = Message.fromJson(data['message']);
        showChatModel?.data?.messages?.insert(0, newMessage);
        emit(GetChatSuccess());
      }
    } catch (e) {
      log('onEvent error: $e');
    }
  }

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

  Future<void> sendMessage(String familyId, String userId) async {
    emit(SendMessageLoadingState());
    final response = await repo.sendMessage(
      familyId: familyId,
      message: messageController.text,
    );
    response.fold(
      (l) => emit(SendMessageErrorState(l.toString())),
      (r) {
        messageController.clear();
        emit(SendMessageSuccessState());
      },
    );
  }

  String formatSmartDateTime(String inputDate) {
    final date = DateTime.parse(inputDate);
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return DateFormat('h:mm a').format(date);
    } else if (difference.inDays == 1) {
      return 'Yesterday ${DateFormat('h:mm a').format(date)}';
    } else if (difference.inDays < 7) {
      return DateFormat('EEEE, h:mm a').format(date);
    } else {
      return DateFormat('dd MMM yyyy, h:mm a').format(date);
    }
  }
}
