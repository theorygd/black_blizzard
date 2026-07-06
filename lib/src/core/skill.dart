part of black_blizzard;

/// Shared skill interface for character, murderer, and future location effects.
abstract class Skill {
  String get name;

  /// Called before an action resolves.
  ActionResult beforeAction(GameState state, Action action, Player actor) {
    return const ActionResult.allowed();
  }

  /// Called after an action resolves.
  void afterAction(GameState state, Action action, Player actor, ActionResult result) {}
}

/// A light-weight response object used by skills and rules.
class ActionResult {
  const ActionResult.allowed()
      : allowed = true,
        message = null,
        data = const <String, Object?>{};

  const ActionResult.blocked(this.message)
      : allowed = false,
        data = const <String, Object?>{};

  const ActionResult.modified(this.data, {this.message}) : allowed = true;

  final bool allowed;
  final String? message;
  final Map<String, Object?> data;
}

