part of black_blizzard;

/// Base clue type.
abstract class Clue {
  const Clue(this.name, {this.visible = true});

  final String name;
  final bool visible;
}

class TraceClue extends Clue {
  const TraceClue(super.name, {super.visible = true});
}

class ItemClue extends Clue {
  const ItemClue(super.name, {super.visible = true});
}

class IdentityClue extends Clue {
  const IdentityClue(super.name, {super.visible = true});
}

class MethodClue extends Clue {
  const MethodClue(super.name, {super.visible = true});
}

