// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/message_chat.dart';
import '../repositories/chat_repo.dart';

import '../../../../../../core/usecases/usecases.dart';

class AddMessage extends UseCase<MessageChatResponse, AddMessageParams> {
  final ChatRepository repository;

  AddMessage({required this.repository});
  @override
  Future<Either<Failure, MessageChatResponse>> call(
      AddMessageParams params) async {
    return await repository.addMessage(params: params);
  }
}

class AddMessageParams {
  final String? chatId;
  // final String? toType;
  final String? toId;
  final String? message;
  // File? image;

  AddMessageParams({
    this.chatId,
    // this.toType,
    this.toId,
    this.message,
    // this.image,
  });

  Future<Map<String, dynamic>> toMap() async {
    final Map<String, dynamic> body = {
      'to_type': 'user',
      'to_id': toId,
      'message': message!.trim(),
    };
    // MultipartFile? image;
    // if (params.image != null) {
    //   image = await MultipartFile.fromFile(params.image!.path,
    //       filename: params.image!.path);
    //   body.addAll({'images': image});
    // }
    // if (message!.isNotEmpty) {
    //   body.addAll({'message': message!.trim()});
    // }
    return body;
  }
}
