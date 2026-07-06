part of black_blizzard;

class NightPhase extends PhaseController {
  const NightPhase();

  @override
  String get name => 'night';

  @override
  Future<void> run(GameEngine engine) async {
    engine.state.phase = Phase.night;
    engine.state.log.write('阶段进入：夜晚');
    await engine.collectTunnelAcks('夜晚');
    engine.state.log.write('阶段退出：夜晚');
  }
}
