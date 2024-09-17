/// The state of a WebSocket connection.
/// 
abstract class ConnectionState {
  const ConnectionState();
}

/// The WebSocket connection has not yet been established.
/// 
class Connecting extends ConnectionState {
  const Connecting();
}

/// The WebSocket connection is established and communication is possible.
/// 
class Connected extends ConnectionState {
  const Connected();
}

/// The WebSocket connection was lost
/// and is in the process of being re-established.
/// 
class Reconnecting extends ConnectionState {
  const Reconnecting();
}

/// The WebSocket connection was lost and has been re-established.
/// 
class Reconnected extends ConnectionState {
  const Reconnected();
}

/// The WebSocket connection is going through the closing handshake,
/// or the close() method has been invoked.
/// 
class Disconnecting extends ConnectionState {
  const Disconnecting();
}

/// The WebSocket connection has been closed or could not be established.
/// 
class Disconnected extends ConnectionState {
  const Disconnected({this.reason, this.error});

  /// The error responsible for the disconnection.
  final Object? error;

  /// The WebSocket connection close reason.
  final String? reason;
}
