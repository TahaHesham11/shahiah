part of 'chat_cubit.dart';

abstract class ChatStates {}

class ChatInitialState extends ChatStates {}

class GetAllChatsLoadingState extends ChatStates {}

class GetAllChatsSuccessState extends ChatStates {}

class GetAllChatsErrorState extends ChatStates {
  final String error;
  GetAllChatsErrorState(this.error);
}

class ShowChatLoadingState extends ChatStates {}

class ShowChatSuccessState extends ChatStates {}

class ShowChatErrorState extends ChatStates {
  final String error;
  ShowChatErrorState(this.error);
}

class SendMessageLoadingState extends ChatStates {}

class SendMessageSuccessState extends ChatStates {}

class SendMessageErrorState extends ChatStates {
  final String error;
  SendMessageErrorState(this.error);
}

class GetChatSuccess extends ChatStates {}

class ChatChannelConnecting extends ChatStates {}

class ChatChannelConnected extends ChatStates {}

class ChatChannelError extends ChatStates {
  final String error;
  ChatChannelError(this.error);
}

class NewMessageReceivedState extends ChatStates {
  final Message newMessage;

  NewMessageReceivedState(this.newMessage);
}
