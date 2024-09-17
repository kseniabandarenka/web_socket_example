import 'package:uni_clean_arch/uni_clean_arch.dart';
import 'package:web_socket_example/web_socket_example.dart';

abstract class ChatEvent extends UniObject {
  const ChatEvent();

  factory ChatEvent.disconnectSocket() = DisconnectSocketEvent;

  factory ChatEvent.connectSocket() = ConnectSocketEvent;

  const factory ChatEvent.sendMessage({
    required String message,
  }) = ChatSendMessageEvent;

  const factory ChatEvent.getMessage({
    required String message,
  }) = ChatGetMessageEvent;

  const factory ChatEvent.getState({
    required ConnectionState state,
  }) = ChatGetStateEvent;
}


class ChatSendMessageEvent extends ChatEvent {
  final String message;

  const ChatSendMessageEvent({required this.message});

  @override
  List<Object?> get props => [message];
}

class ChatGetMessageEvent extends ChatEvent {
  final String message;

  const ChatGetMessageEvent({required this.message});

  @override
  List<Object?> get props => [message];
}

class ChatGetStateEvent extends ChatEvent {
  final ConnectionState state;

  const ChatGetStateEvent({required this.state});

  @override
  List<Object?> get props => [state];
}

class DisconnectSocketEvent extends ChatEvent {
  @override
  List<Object?> get props => [];
}

class ConnectSocketEvent extends ChatEvent {
  @override
  List<Object?> get props => [];
}
