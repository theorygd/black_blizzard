part of black_blizzard;

/// The top-level coordinator. It only owns setup, looping, and victory checks.
class GameEngine {
  GameEngine(this.state, {List<Tunnel>? tunnels}) : tunnels = tunnels ?? <Tunnel>[];

  final GameState state;
  final List<Tunnel> tunnels;

  void setup() {
    state.phase = Phase.setup;
    state.log.write('阶段切换：准备阶段');
  }

  Future<void> run() async {
    await runSetup();
    await runNight();
    await runDawn();
    await runConfirmDead();
    await runFreeMove();
    await runVote();
    finishIfNeeded();
  }

  Future<void> runSetup() async {
    await const SetupPhase().run(this);
  }

  Future<void> runNight() async {
    await const NightPhase().run(this);
  }

  Future<void> runDawn() async {
    await const DawnPhase().run(this);
  }

  Future<void> runConfirmDead() async {
    await const ConfirmDeadPhase().run(this);
  }

  Future<void> runFreeMove() async {
    await const FreeMovePhase().run(this);
  }

  Future<void> runVote() async {
    await const VotePhase().run(this);
  }

  void finishIfNeeded() {
    if (state.phase != Phase.ended) {
      state.phase = Phase.ended;
      state.log.write('游戏结束判定完成');
    }
  }

  Future<void> collectTunnelAcks(String stageName) async {
    for (final tunnel in tunnels) {
      await tunnel.acknowledge('确认完成：$stageName');
    }
    state.log.write('阶段确认收齐：$stageName');
  }

  Future<ActionResult> execute(Action action) async {
    state.log.write('Action开始：${action.type} by ${action.actor.name}');
    final before = _consultSkills(action.actor, action);
    if (!before.allowed) {
      state.log.write('Action被阻止：${before.message ?? '未知原因'}');
      return before;
    }

    final result = action.resolve(state);
    _notifyAfter(action, result);
    state.log.write('Action结束：${action.type} => ${result.message ?? 'ok'}');
    return result;
  }

  Future<void> dawnAnnouncement() async {
    state.log.write('黎明公示：天亮了');
    await const DawnPhase().run(this);
  }

  Future<ActionResult> beginFreeMove(Player actor, Location destination) {
    return execute(MoveAction(actor, destination));
  }

  Future<ActionResult> beginVote(Player actor, Player? target) {
    return execute(VoteAction(actor, target));
  }

  Future<ActionResult> commitMurder(Player actor, Player victim, String method, Location location) {
    return execute(MurderAction(actor, method: method, victim: victim, murderLocation: location));
  }

  ActionResult _consultSkills(Player actor, Action action) {
    for (final skill in actor.skills) {
      final result = skill.beforeAction(state, action, actor);
      if (!result.allowed) {
        return result;
      }
    }
    return const ActionResult.allowed();
  }

  void _notifyAfter(Action action, ActionResult result) {
    for (final skill in action.actor.skills) {
      skill.afterAction(state, action, action.actor, result);
    }
  }
}
