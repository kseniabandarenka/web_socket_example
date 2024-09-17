/// RU: Класс [ChatDataSource] предназначен для работы с rocket chat.
///
/// ENG: The [ChatDataSource] class is designed to work with rocket chat.
///
abstract class ChatDataSource {

  /// RU: Метод [subscribeChatMessages] возвращает stream сообщений чата.
  ///
  /// ENG: The [subscribeChatMessages] method return stream with chat messages.
  ///
  Stream<String> subscribeChatMessages();

  /// RU: Метод [pingChatSendMessage] пингует сервер на отправку сообщения чата посредством вебсокета.
  ///
  /// ENG: The [pingChatSendMessage] ping back to send chat message by webSocket.
  ///
  Future<void> pingChatSendMessage(String message);
}
