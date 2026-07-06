part of black_blizzard;

/// High-level game phase labels used by state and engine.
enum Phase {
  setup,
  night,
  dawn,
  confirmDead,
  freeMove,
  vote,
  ended,
}

/// Base phase contract. Each phase can collect tunnel acknowledgements.
abstract class PhaseController {
  const PhaseController();

  String get name;

  Future<void> run(GameEngine engine);
}
