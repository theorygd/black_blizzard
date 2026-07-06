part of black_blizzard;

/// A compact record of a murder outcome.
class CrimeInfo {
  const CrimeInfo({
    required this.victim,
    required this.method,
    required this.murderLocation,
    required this.deathLocation,
    this.clues = const <Clue>[],
  });

  final String victim;
  final String method;
  final String murderLocation;
  final String deathLocation;
  final List<Clue> clues;
}
