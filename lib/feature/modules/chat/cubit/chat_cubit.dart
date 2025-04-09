import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

import '../../../../core/consts/logger.dart';
import '../../../../core/consts/strings.dart';
import '../../../../core/helpers/network/repository/repository_imports.dart';
import '../../../../core/models/chat/get_all_message_response.dart';
import '../../../../core/models/chat/message.dart';
import '../../../../core/models/chat/show_chat_response.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatStates> {
  final Repository repo;
  ChatCubit(this.repo) : super(ChatInitialState());

  static ChatCubit of(context) => BlocProvider.of(context);

  GetAllMessageResponse? allMessageResponse;
  ShowChatResponse? showChatModel;

  PusherChannelsFlutter pusher = PusherChannelsFlutter.getInstance();
  PusherChannel? pusherChannel;

  final TextEditingController messageController = TextEditingController();
  List<Message> get message => showChatModel?.data?.messages ?? [];

  // Initialize Pusher
  Future<void> initPusher() async {
    try {
      await pusher.init(
        apiKey: PusherConfig.apiKey,
        cluster: PusherConfig.cluster,
        onConnectionStateChange: onConnectionStateChange,
        onError: (message, code, error) => PrintLog.e('Pusher error: $message | $code | $error'),

        ///
        onSubscriptionSucceeded: (channelName, data) => PrintLog.i('onSubscriptionSucceeded: $channelName data: $data'),
        onEvent: onEvent,
        // onSubscriptionError: onSubscriptionError,
        // onDecryptionFailure: onDecryptionFailure,
        // onMemberAdded: onMemberAdded,
        // onMemberRemoved: onMemberRemoved,
        // authEndpoint: "<Your Authendpoint>",
        // onAuthorizer: onAuthorizer
      );
      await pusher.connect();
    } catch (e) {
      PrintLog.e('Failed to init Pusher: $e');
    }
  }

  void onConnectionStateChange(dynamic currentState, dynamic previousState) {
    PrintLog.i('Connection: $currentState');
  }

  // Connect to the chat channel
  Future<void> connectChatChannel(int chatId) async {
    final channelName = '${PusherConfig.chatChannelName}$chatId';
    try {
      pusherChannel?.unsubscribe();
      pusherChannel = await pusher.subscribe(
        channelName: channelName,
        onEvent: (event) => onEvent(event),
      );
      PrintLog.i('Subscribed to channel: $channelName');
    } catch (e) {
      PrintLog.e('Failed to subscribe to channel: $e');
    }
  }

  // Handle incoming Pusher events
  void onEvent(PusherEvent event) {
    try {
      if (event.eventName == 'new-message') {
        final data = json.decode(event.data ?? '{}');
        final message = Message.fromJson(data['message']);
        showChatModel?.data?.messages?.insert(0, message); // Add the new message at the top
        emit(GetChatSuccess());
      }
    } catch (e) {
      PrintLog.e('onEvent error: $e');
    }
  }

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

  // Show a specific chat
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
        if (r.success == true && r.data != null) {
          showChatModel?.data?.messages?.addAll(r.data!.messages ?? []);
          messageController.clear();
          emit(SendMessageSuccessState());
        } else {
          emit(SendMessageErrorState(r.message ?? 'Error sending message'));
        }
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
