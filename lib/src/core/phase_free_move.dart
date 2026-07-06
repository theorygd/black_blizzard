part of black_blizzard;

class FreeMovePhase extends PhaseController {
  const FreeMovePhase();

  @override
  String get name => 'freeMove';

  @override
  Future<void> run(GameEngine engine) async {
    engine.state.phase = Phase.freeMove;
    engine.state.log.write('阶段进入：自由移动');
    await engine.collectTunnelAcks('自由移动');
    engine.state.log.write('阶段退出：自由移动');
  }
}
