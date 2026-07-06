part of black_blizzard;

/// Builds and catalogues clue instances for rule resolution.
class ClueAssemble {
  ClueAssemble._();

  static final ClueAssemble instance = ClueAssemble._();

  final List<Clue> catalog = <Clue>[];

  void register(Clue clue) {
    catalog.add(clue);
  }

  List<Clue> byName(String name) {
    return catalog.where((clue) => clue.name == name).toList(growable: false);
  }
}
