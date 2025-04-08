class GetChatState {}

class GetChatInitial extends GetChatState {}

class GetChatLoadingMoreState extends GetChatState {}

class GetChatLoading extends GetChatState {}

class GetChatError extends GetChatState {
  final String message;
  GetChatError(this.message);
}

class GetChatSuccess extends GetChatState {}
