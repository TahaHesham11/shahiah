import 'package:easy_localization/easy_localization.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/util/api_base_helper.dart';
import '../../domain/entities/chat.dart';
import '../../domain/entities/message_chat.dart';
import '../../domain/use_cases/add_message.dart';
import '../../domain/use_cases/get_chat.dart';

import '../../../../core/util/logger.dart';

const String getChatApi = '/driver-api/v1/chat/chats/show-chat';

String sendMessageApi(String id) =>
    '/driver-api/v1/chat/chats/$id/send-message';

abstract class ChatRemoteDataSource {
  Future<ChatResponse> getChat({required GetChatParams params});
  Future<MessageChatResponse> addMessage({required AddMessageParams params});
}

class ChatRemoteDataSourceImp implements ChatRemoteDataSource {
  final ApiBaseHelper helper;

  ChatRemoteDataSourceImp({required this.helper});

  @override
  Future<MessageChatResponse> addMessage(
      {required AddMessageParams params}) async {
    try {
      final response = await helper.post(
        url: sendMessageApi('${params.chatId}'),
        body: await params.toMap(),
      );
      return MessageChatResponse.fromJson(response);
    } catch (e) {
      PrintLog.e(e.toString());
      String message = tr('error_please_try_again');
      if (e is ServerException) {
        message = e.message;
      }
      throw ServerException(message: message);
    }
  }

  @override
  Future<ChatResponse> getChat({required GetChatParams params}) async {
    try {
      final response = await helper.post(
        url: getChatApi,
        body: {
          'type': 'user_driver',
          'order_id': params.id,
        },
      );
      final ChatResponse user = ChatResponse.fromJson(response);

      return user;
    } on ServerException catch (e) {
      throw ServerException(message: e.message);
    }
  }
}
