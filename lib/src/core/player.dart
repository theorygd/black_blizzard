part of black_blizzard;

/// A player instance that carries a character and a mutable skill list.
class Player {
  Player({
    required this.name,
    required this.character,
    required this.location,
    this.isDirector = false,
  }) : skills = List<Skill>.from(character.initialSkills);

  final String name;
  final Character character;
  Location location;
  final bool isDirector;
  bool alive = true;
  int normalMoves = 1;
  int extraMoves = 0;
  final List<Skill> skills;

  void addSkill(Skill skill) {
    skills.add(skill);
  }

  void replaceSkills(Iterable<Skill> nextSkills) {
    skills
      ..clear()
      ..addAll(nextSkills);
  }
  String toString() {
  	return name;
  }
}
