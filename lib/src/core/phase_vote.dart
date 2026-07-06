part of black_blizzard;

class VotePhase extends PhaseController {
  const VotePhase();

  @override
  String get name => 'vote';

  @override
  Future<void> run(GameEngine engine) async {
    engine.state.phase = Phase.vote;
    engine.state.log.write('阶段进入：公决');
    await engine.collectTunnelAcks('公决');
    engine.state.log.write('阶段退出：公决');
  }
}
