part of black_blizzard;

/// A role template, renamed to Character as requested.
class Character {
  const Character({
    required this.name,
    this.initialSkills = const <Skill>[],
    this.defaultClues = const <Clue>[],
  });

  final String name;
  final List<Skill> initialSkills;
  final List<Clue> defaultClues;
}

