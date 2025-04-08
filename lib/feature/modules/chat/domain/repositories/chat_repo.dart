import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';

import '../entities/message_chat.dart';
import '../use_cases/add_message.dart';
import '../use_cases/get_chat.dart';
import '../entities/chat.dart';

abstract class ChatRepository {
  Future<Either<Failure, ChatResponse>> getChat(
      {required GetChatParams params});
  Future<Either<Failure, MessageChatResponse>> addMessage(
      {required AddMessageParams params});
}
