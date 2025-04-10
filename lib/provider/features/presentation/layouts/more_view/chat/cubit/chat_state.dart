part of 'chat_cubit.dart';

sealed class ChatState {}

final class ChatInitial extends ChatState {}

final class GetAllChatLoading extends ChatState {}

final class GetAllChatSuccess extends ChatState {}

final class GetAllChatError extends ChatState {}

final class GetOneChatLoading extends ChatState {}

final class GetOneChatSuccess extends ChatState {}

final class GetOneChatError extends ChatState {}

final class SendChatLoading extends ChatState {}

final class SendChatSuccess extends ChatState {}

final class SendChatError extends ChatState {}

final class UseMessage extends ChatState {}
