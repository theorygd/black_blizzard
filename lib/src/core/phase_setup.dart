part of black_blizzard;

class SetupPhase extends PhaseController {
  const SetupPhase();

  @override
  String get name => 'setup';

  @override
  Future<void> run(GameEngine engine) async {
    engine.state.phase = Phase.setup;
    engine.state.log.write('阶段进入：准备阶段');
    await engine.collectTunnelAcks('准备阶段');
    engine.state.log.write('阶段退出：准备阶段');
  }
}
