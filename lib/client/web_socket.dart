import 'dart:async';

import 'package:web_socket_channel/web_socket_channel.dart' show WebSocketChannel;
import 'package:web_socket_example/web_socket_example.dart';


final _defaultBackoff = ConstantBackoff(const Duration(milliseconds: 100),
);

/// A reusable WebSocket client for Dart.
///
class WebSocket {
  WebSocket(
    Uri uri, {
    Iterable<String>? protocols,
    ConstantBackoff? backoff,
  })  : _uri = uri,
        _protocols = protocols,
        _backoff = backoff ?? _defaultBackoff {
    _connect();
  }

  final Uri _uri;
  final Iterable<String>? _protocols;
  final ConstantBackoff _backoff;

  final _messageController = StreamController<dynamic>.broadcast();
  final _connectionController = ConnectionController();

  Timer? _backoffTimer;

  WebSocketChannel? _channel;

  bool get _isConnected {
    final connectionState = _connectionController.state;
    return connectionState is Connected ||
        connectionState is Reconnected ||
        connectionState is Disconnecting;
  }

  bool get _isReconnecting {
    return _connectionController.state == const Reconnecting();
  }

  bool get _isDisconnecting {
    return _connectionController.state == const Disconnecting();
  }

  bool _isClosedByClient = false;

  Future<void> _connect() async {
    if (_isConnected) return;

    void attemptToReconnect([Object? error]) {
      if (_isClosedByClient || _isReconnecting || _isDisconnecting) return;
      _connectionController.add(
        Disconnected(
          reason: _channel?.closeReason,
          error: error,
        ),
      );
      _channel = null;
      _reconnect();
    }

    try {
      final channel = await WebSocketChannel.connect(
        _uri,
        protocols: _protocols,
      );

      final connectionState = _connectionController.state;
      if (connectionState is Reconnecting) {
        _connectionController.add(const Reconnected());
      } else if (connectionState is Connecting) {
        _connectionController.add(const Connected());
      }

      _channel = channel;
      _channel!.stream.listen(
        (message) {
          if (_messageController.isClosed) return;
          _messageController.add(message);
        },
        onDone: attemptToReconnect,
        cancelOnError: true,
      );
    } catch (error) {
      print(error);
      attemptToReconnect(error);
    }
  }

  Future<void> _reconnect() async {
    if (_isClosedByClient || _isConnected) return;

    _connectionController.add(const Reconnecting());

    await _connect();

    if (_isClosedByClient || _isConnected) {
      _backoffTimer?.cancel();
      return;
    }

    _backoffTimer?.cancel();
    _backoffTimer = Timer(_backoff.next(), _reconnect);
  }

  /// The stream of messages received from the WebSocket server.
  Stream<dynamic> get messages => _messageController.stream;

  /// The WebSocket [Connection].
  Connection get connection => _connectionController;

  /// Enqueues the specified data to be transmitted
  /// to the server over the WebSocket connection.
  void send(dynamic message) => _channel?.sink.add(message);

  /// Closes the connection and frees any resources.
  void close([int? code, String? reason]) {
    if (_connectionController.state is Disconnected) return;
    _isClosedByClient = true;
    _backoffTimer?.cancel();
    _connectionController.add(const Disconnecting());
    Future.wait<void>([
      if (_channel != null) _channel!.sink.close(code, reason),
    ]).whenComplete(() {
      _connectionController.add(Disconnected(reason: reason));
      _messageController.close();
      _connectionController.close();
    });
  }
}
