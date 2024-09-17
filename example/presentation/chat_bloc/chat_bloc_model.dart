import 'package:uni_clean_arch/uni_clean_arch.dart';
import 'package:web_socket_example/web_socket_example.dart';

class ChatBlocModel extends UniObject {
  final List<Message> messages;
  final ConnectionState state;

  ChatBlocModel({
    required this.messages,
    required this.state,
  });

  ChatBlocModel.empty()
      : messages = [],
        state = Connecting();

  ChatBlocModel copyWith({
    List<Message>? messages,
    ConnectionState? state,
  }) {
    return ChatBlocModel(
      messages: messages ?? this.messages,
      state: state ?? this.state,
    );
  }
  
  
  @override
  List<Object?> get props => [
        messages,
        state,
      ];
}

class Message extends UniObject {
  final String message;
  final Sender sender;
  Message({
    required this.message,
    required this.sender,
  });
  
  @override
  List<Object?> get props => [
        message,
        sender,
      ];
}

enum Sender { sender, recipient }
