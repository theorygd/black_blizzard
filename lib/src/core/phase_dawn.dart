part of black_blizzard;

class DawnPhase extends PhaseController {
  const DawnPhase();

  @override
  String get name => 'dawn';

  @override
  Future<void> run(GameEngine engine) async {
    engine.state.phase = Phase.dawn;
    engine.state.log.write('阶段进入：黎明');
    await engine.collectTunnelAcks('黎明公示');
    engine.state.log.write('阶段退出：黎明');
  }
}
