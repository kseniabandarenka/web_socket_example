// import 'dart:convert';

// import 'package:flutter/foundation.dart';
// import 'package:web_socket_example/web_socket_example.dart';
// import '../chat_data_source.dart';


// class RemoteRocketChatEventsDataSource extends ChatDataSource {
//   final WebSocket socketClient;

//   RemoteRocketChatEventsDataSource({
//     required this.socketClient,
//   });


//   @override
//   Stream<String> subscribeChatMessages() {
//     return socketClient.connection.listen((message){
//         return response;
//       },
//     );
//   }

//   @override
//   Stream<RocketChatConfigResponseBody> subscribeRocketChatConfig() {
    
//   }

//   @override
//   Future<void> pingRocketChatConfig(String partyId) async {
//     return socketClient.pingSocket(
//       _configPingDestination,
//       jsonEncode(RocketChatConfigRequestBody(partyId: partyId)),
//     );
//   }

//   @override
//   Future<void> pingRocketChatRegisterChat(
//     String partyId,
//     String departmentId,
//   ) async {
//     return socketClient.pingSocket(
//       _registerPingDestination,
//       jsonEncode(RocketChatRegisterRequestBody(
//         partyId: partyId,
//         departmentId: departmentId,
//       )),
//     );
//   }

//   @override
//   Future<void> pingRocketChatCloseChat() async {
//     return socketClient.pingSocket(
//       _closePingDestination,
//       null,
//     );
//   }

//   @override
//   Future<void> pingRocketChatSendMessage(String message) async {
//     return socketClient.pingSocket(
//       _sendMessageDestination,
//       jsonEncode(RocketChatMessageRequestBody(
//         message: message,
//       )),
//     );
//   }

//   @override
//   Stream<RocketChatMessageResponseBody> subscribeRocketChatMessages() {
//     return socketClient.subscribeTopic(
//       destination: _messagesTopicDestination,
//       converter: (body) {
//         if (kDebugMode) {
//           print(body);
//         }

//         var response =
//             RocketChatMessageResponseBody.fromJson(json.decode(body));

//         return response;
//       },
//     );
//   }
  
//   @override
//   Future<void> pingChatSendMessage(String message) {
//     // TODO: implement pingChatSendMessage
//     throw UnimplementedError();
//   }
// }
