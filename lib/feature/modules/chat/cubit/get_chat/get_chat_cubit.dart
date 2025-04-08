import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

import '../../../../../common/alert_message.dart';
import '../../../../../core/consts/logger.dart';
import '../../../../../core/consts/strings.dart';
import '../../../../../core/helpers/di/di.dart';
import '../../domain/entities/chat.dart';
import '../../domain/use_cases/get_chat.dart';
import 'get_chat_state.dart';

class GetChatCubit extends Cubit<GetChatState> {
  GetChatCubit({required this.getChat}) : super(GetChatInitial());

  final GetChatUseCase getChat;
  final TextEditingController messageTextController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  ChatData chatData = ChatData();
  List<Message> _message = <Message>[];
  List<Message> get message => _message;

  int currentPage = 1;
  bool isMore = true;
  Future<void> fGetChat({required String id, bool? ifFirst}) async {
    isMore = ifFirst ?? isMore;
    if (ifFirst ?? false) {
      currentPage = 1;
    }

    if (isMore) {
      if (currentPage == 1) {
        _message = <Message>[];
        emit(GetChatLoading());
      } else {
        emit(GetChatLoadingMoreState());
      }

      final response = await getChat(GetChatParams(id: id));
      response.fold(
        (l) {
          showErrorToast(l.toString());
          emit(GetChatError(l.toString()));
        },
        (r) {
          _message = r.data.messages?.reversed.toList() ?? [];
          chatData = r.data;
          emit(GetChatSuccess());
        },
      );
    }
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

  void insertMessage(Message message) {
    _message.insert(0, message);
    emit(GetChatInitial());
    emit(GetChatSuccess());
  }
}
