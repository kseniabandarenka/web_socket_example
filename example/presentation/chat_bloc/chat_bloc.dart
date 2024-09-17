import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:web_socket_example/web_socket_example.dart';

import 'chat_bloc_event.dart';
import 'chat_bloc_model.dart';
import 'chat_bloc_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final WebSocket socketClient;
  late StreamSubscription<dynamic> messagesStreamSubscription;
  late StreamSubscription<ConnectionState> statesStreamSubscription;

  ChatBloc({required this.socketClient})
      : super(ChatState.initial(ChatBlocModel.empty())) {
    on<ChatSendMessageEvent>(_onSendMessageEvent);
    on<ChatGetMessageEvent>(_onGetMessageEvent);
    on<ChatGetStateEvent>(_onGetStateEvent);
    on<DisconnectSocketEvent>(_onDisconnectSocketEvent);

    messagesStreamSubscription = socketClient.messages.listen((message) {
      add(ChatEvent.getMessage(message: message));
    });

    statesStreamSubscription = socketClient.connection.listen((state) {
      add(ChatEvent.getState(state: state));
    });
  }

  @override
  Future<void> close() {
    messagesStreamSubscription.cancel();
    return super.close();
  }

  void _onDisconnectSocketEvent(
    DisconnectSocketEvent event,
    Emitter<ChatState> emit,
  ) async {
    emit(
      ChatState.loading(state.chatBlocModel),
    );
    try {
      socketClient.close();
      emit(ChatState.closeChat(state.chatBlocModel));
    } catch (e) {
      emit(
        ChatState.error(state.chatBlocModel, error: e.toString()),
      );
    }
  }

  void _onSendMessageEvent(
    ChatSendMessageEvent event,
    Emitter<ChatState> emit,
  ) {
    emit(
      ChatState.loading(state.chatBlocModel),
    );
    if (event.message != '') {
      try {
        socketClient.send(event.message);
        List<Message> messages = []..addAll(state.chatBlocModel.messages);
        messages.add(Message(message: event.message, sender: Sender.sender));
        emit(ChatState.success(
            state.chatBlocModel.copyWith(messages: messages)));
      } catch (e) {
        emit(
          ChatState.error(state.chatBlocModel, error: e.toString()),
        );
      }
    }
  }

  void _onGetMessageEvent(
    ChatGetMessageEvent event,
    Emitter<ChatState> emit,
  ) {
    //new list
    final List<Message> messages = []..addAll(state.chatBlocModel.messages);
    if (!(event.message == state.chatBlocModel.messages.last.message &&
        messages.last.sender == Sender.sender)) {
      messages.add(Message(message: event.message, sender: Sender.recipient));
      emit(ChatState.success(state.chatBlocModel.copyWith(messages: messages)));
    }
  }

  void _onGetStateEvent(
    ChatGetStateEvent event,
    Emitter<ChatState> emit,
  ) {
    emit(ChatState.success(state.chatBlocModel.copyWith(state: event.state)));
  }
}
