/// A constant backoff strategy.
/// This backoff strategy will always return the same value.
///
/// ```dart
/// ConstantBackoff(Duration(seconds: 1))
///   ..next() // Duration(seconds: 1)
///   ..next() // Duration(seconds: 1)
///   ..next(); // Duration(seconds: 1)
/// ```
class ConstantBackoff {

  const ConstantBackoff(this.duration);

  /// The constant backoff duration.
  final Duration duration;

  Duration next() => duration;

}
