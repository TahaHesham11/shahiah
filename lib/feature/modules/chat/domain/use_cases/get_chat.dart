import 'package:dartz/dartz.dart';
import '../entities/chat.dart';
import '../repositories/chat_repo.dart';

import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecases.dart';

class GetChatUseCase extends UseCase<ChatResponse, GetChatParams> {
  final ChatRepository repository;
  GetChatUseCase({required this.repository});
  @override
  Future<Either<Failure, ChatResponse>> call(GetChatParams params) async {
    return await repository.getChat(params: params);
  }
}

class GetChatParams {
  final String? id;

  GetChatParams({required this.id});
}
