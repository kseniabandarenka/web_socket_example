import 'package:uni_clean_arch/uni_clean_arch.dart';

import 'chat_bloc_model.dart';

abstract class ChatState extends UniObject {
  final ChatBlocModel chatBlocModel;

  const ChatState(this.chatBlocModel);

  const factory ChatState.initial(chatBlocModel) = InitState;

  const factory ChatState.loading(chatBlocModel) = LoadingState;

  const factory ChatState.success(chatBlocModel) = SuccessState;

  const factory ChatState.getMessageSuccess(chatBlocModel) =
      GetMessageSuccessState;

  const factory ChatState.closeChat(chatBlocModel) = CloseChatStateState;

  const factory ChatState.error(
    chatBlocModel, {
    required String error,
  }) = ChatStateError;
}

class InitState extends ChatState {
  const InitState(chatBlocModel) : super(chatBlocModel);

  @override
  List<Object?> get props => [chatBlocModel];
}

class LoadingState extends ChatState {
  const LoadingState(chatBlocModel) : super(chatBlocModel);

  @override
  List<Object?> get props => [chatBlocModel];
}

class SuccessState extends ChatState {
  const SuccessState(chatBlocModel) : super(chatBlocModel);

  @override
  List<Object?> get props => [chatBlocModel];
}

class GetMessageSuccessState extends ChatState {
  const GetMessageSuccessState(chatBlocModel) : super(chatBlocModel);

  @override
  List<Object?> get props => [chatBlocModel];
}

class CloseChatStateState extends ChatState {
  const CloseChatStateState(chatBlocModel) : super(chatBlocModel);

  @override
  List<Object?> get props => [chatBlocModel];
}

class ChatStateError extends ChatState {
  final String error;

  const ChatStateError(chatBlocModel, {required this.error})
      : super(chatBlocModel);

  @override
  List<Object> get props => [chatBlocModel, error];
}
