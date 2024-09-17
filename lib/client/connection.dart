import 'dart:async';
import 'package:web_socket_example/web_socket_example.dart';

/// An object which contains information regarding the
/// current WebSocket connection.
/// 
abstract class Connection extends Stream<ConnectionState> {
  /// The current state of the WebSocket connection.
  /// 
  ConnectionState get state;
}

/// A WebSocket connection controller.
/// 
class ConnectionController extends Connection {
  ConnectionController()
      : _state = const Connecting(),
        _controller = StreamController<ConnectionState>.broadcast();

  ConnectionState _state;
  final StreamController<ConnectionState> _controller;

  @override
  ConnectionState get state => _state;

  @override
  StreamSubscription<ConnectionState> listen(
    void Function(ConnectionState event)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) {
    return _stream.distinct().listen(
          onData,
          onError: onError,
          onDone: onDone,
          cancelOnError: cancelOnError,
        );
  }

  Stream<ConnectionState> get _stream async* {
    yield _state;
    yield* _controller.stream;
  }

  /// Notifies listeners of a new connection [state].
  /// 
  void add(ConnectionState state) {
    _state = state;
    _controller.add(state);
  }

  /// Closes the controller's stream.
  /// 
  void close() => _controller.close();
}
