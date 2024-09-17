// ignore_for_file: avoid_print
//import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:web_socket_example/web_socket_example.dart';

import 'presentation/chat_page.dart';
import 'presentation/chat_bloc/chat_bloc.dart';

void main() async {
  // //Create a WebSocket client.
  // final uri = Uri.parse(
  //   //"",);
  //     'wss://free.blr2.piesocket.com/v3/1?api_key=ykQzOc5wzD92KdcbtmSPfEw2obz371C8OYAdIvPL&notify_self=1');
  // const backoff = ConstantBackoff(Duration(seconds: 1));
  // final socket = WebSocket(uri, backoff: backoff);

  // // Listen for changes in the connection state.
  // socket.connection.listen((state) => print('state: "$state"'));

  // // Send a message to the server.
  // socket.send('ping');
  // // Listen for incoming messages.
  // socket.messages.listen((message) {
  //   print('message: "$message"');
  // });

  // await Future<void>.delayed(const Duration(seconds: 10));

  // //Close the connection.
  // socket.close();

  // final Dio dio = Dio();

  //  var response = await dio.get('http://www.google.com');
  //  print(response);

  //  final rs = await dio.get(
  //   'wss://free.blr2.piesocket.com/v3/1?api_key=ykQzOc5wzD92KdcbtmSPfEw2obz371C8OYAdIvPL&notify_self=1',
  //   options: Options(
  //       responseType:
  //           ResponseType.stream), // Set the response type to `stream`.
  // );
  //print(rs.data.stream);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const title = 'WebSocket Demo';
    final uri = Uri.parse(
      //"");
        'wss://free.blr2.piesocket.com/v3/1?api_key=ykQzOc5wzD92KdcbtmSPfEw2obz371C8OYAdIvPL&notify_self=1');
    const backoff = ConstantBackoff(Duration(seconds: 1));
    final socket = WebSocket(uri, backoff: backoff);
    return BlocProvider(
      create: (context) => ChatBloc(socketClient: socket),
      child: MaterialApp(
        title: title,
        home: ChatPage(
          socketClient: socket,
        ),
      ),
    );
  }
}
