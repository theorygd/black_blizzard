part of black_blizzard;

class EndedPhase extends PhaseController {
  const EndedPhase();

  @override
  String get name => 'ended';

  @override
  Future<void> run(GameEngine engine) async {
    engine.state.phase = Phase.ended;
    engine.state.log.write('阶段进入：结束');
    engine.state.log.write('阶段退出：结束');
  }
}
