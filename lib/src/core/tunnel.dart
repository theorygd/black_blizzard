part of black_blizzard;

/// Tunnel bridges one player to the engine with async input/output.
class Tunnel {
  Tunnel(this.player);

  final Player player;
  final StreamController<String> _output = StreamController<String>.broadcast();
  final StreamController<String> _input = StreamController<String>();

  Stream<String> get output => _output.stream;

  Sink<String> get input => _input.sink;

  Future<String> request(String prompt) async {
    _output.add(prompt);
    return _input.stream.first;
  }

  Future<void> acknowledge(String message) async {
    _output.add(message);
  }

  Future<void> dispose() async {
    await _output.close();
    await _input.close();
  }
}
