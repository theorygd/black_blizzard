part of black_blizzard;

class ConfirmDeadPhase extends PhaseController {
  const ConfirmDeadPhase();

  @override
  String get name => 'confirmDead';

  @override
  Future<void> run(GameEngine engine) async {
    engine.state.phase = Phase.confirmDead;
    engine.state.log.write('阶段进入：确认死者');
    await engine.collectTunnelAcks('确认死者');
    engine.state.log.write('阶段退出：确认死者');
  }
}
