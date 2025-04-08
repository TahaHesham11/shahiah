class AddMessageState {}

class AddMessageInitial extends AddMessageState {}

class ClearMediaFileState extends AddMessageState {}

class AddMessageLoading extends AddMessageState {}

class AddMessageError extends AddMessageState {
  final String message;
  AddMessageError(this.message);
}

class AddMessageSuccess extends AddMessageState {}
