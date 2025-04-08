import 'package:dartz/dartz.dart';

import '../../../../../core/consts/logger.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/local/auth_local_datasource.dart';
import '../../../../core/util/logger.dart';
import '../../domain/entities/chat.dart';
import '../../domain/entities/message_chat.dart';
import '../../domain/repositories/chat_repo.dart';
import '../../domain/use_cases/add_message.dart';
import '../../domain/use_cases/get_chat.dart';
import '../data_sources/chat_datasource.dart';

class ChatRepoImpl implements ChatRepository {
  final ChatRemoteDataSource remote;
  final AuthLocalDataSource local;
  ChatRepoImpl({required this.remote, required this.local});

  @override
  Future<Either<Failure, MessageChatResponse>> addMessage({required AddMessageParams params}) async {
    try {
      final MessageChatResponse addMessage = await remote.addMessage(params: params);

      return Right(addMessage);
    } on ServerException catch (e) {
      PrintLog.e(e.toString());
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, ChatResponse>> getChat({required GetChatParams params}) async {
    try {
      final ChatResponse getChat = await remote.getChat(params: params);

      return Right(getChat);
    } on ServerException catch (e) {
      PrintLog.e(e.toString());
      return Left(ServerFailure(message: e.message));
    }
  }
}
