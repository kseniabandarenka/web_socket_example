import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:web_socket_example/web_socket_example.dart';

import 'chat_bloc/chat_bloc.dart';
import 'chat_bloc/chat_bloc_event.dart';
import 'chat_bloc/chat_bloc_model.dart';
import 'chat_bloc/chat_bloc_state.dart';

class ChatPage extends StatelessWidget {
  WebSocket socketClient;

  ChatPage({required this.socketClient});

  String message = '';

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChatBloc, ChatState>(
      builder: ((context, state) {
        print(state.chatBlocModel.messages);
        return Scaffold(
            appBar: AppBar(title: const Text('Chat')),
            body: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Text(state.chatBlocModel.state.toString()),
                  Container(
                    height: 200.0,
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ...state.chatBlocModel.messages.map(
                            (item) => Column(
                              children: [
                                Row(
                                  mainAxisAlignment: item.sender == Sender.recipient
                                      ? MainAxisAlignment.start
                                      : MainAxisAlignment.end,
                                  children: [
                                    if (item.sender == Sender.recipient)
                                      CircleAvatar(
                                        backgroundColor: Colors.blueGrey,
                                      ),
                                    SizedBox(
                                      width: 16,
                                    ),
                                    Text(
                                      item.message,
                                      style: TextStyle(
                                          fontSize: 22, color: Colors.black),
                                    ),
                                    SizedBox(
                                      width: 16,
                                    ),
                                    if (item.sender == Sender.sender)
                                    CircleAvatar(
                                      backgroundColor: Colors.deepPurpleAccent,
                                    )
                                  ],
                                ),
                                SizedBox(height: 16,)
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Row(
                    children: [
                      Flexible(
                        child: Container(
                          child: TextField(
                            onChanged: (newMessage) {
                              message = newMessage;
                            },
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      ElevatedButton(
                        onPressed: () {
                          context.read<ChatBloc>().add(
                                ChatEvent.sendMessage(message: message),
                              );
                        },
                        child: Text('Send'),
                      ),
                    ],
                  ),
                  SizedBox(height: 16,),
                  ElevatedButton(
                    onPressed: () {
                      context.read<ChatBloc>().add(
                            ChatEvent.disconnectSocket(),
                          );
                    },
                    child: Text('Disconnect socket'),
                  ),
                ],
              ),
            ));
      }),
    );
  }
}
