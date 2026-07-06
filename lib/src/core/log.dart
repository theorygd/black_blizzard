part of black_blizzard;

/// Central log collector for debugging and future export.
class Log {
  Log._();

  static final Log instance = Log._();

  final List<String> _entries = <String>[];

  List<String> get entries => List.unmodifiable(_entries);

  void write(String message) {
    _entries.add(message);
  }

  void clear() {
    _entries.clear();
  }
}

