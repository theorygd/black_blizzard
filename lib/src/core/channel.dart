part of black_blizzard;

/// Minimal event channel used to publish pickup results.
class Channel {
  Channel._();

  static final Channel instance = Channel._();

  final List<String> messages = <String>[];

  void emit(String message) {
    messages.add(message);
  }
}
