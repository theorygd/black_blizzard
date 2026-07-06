import 'package:black_blizzard/black_blizzard.dart';

Future<void> main() async {
  // Minimal demo for the async engine skeleton.
  final hall = Location(name: '大厅', capacity: 999, isDefault: true);
  final room = Location(name: '卧室', capacity: 1);

  final detective = Player(
    name: '侦探',
    character: const Character(name: '侦探'),
    location: hall,
  );
  final murderer = Player(
    name: '凶手',
    character: const Character(name: '凶手'),
    location: hall,
  );
  final victim = Player(
    name: '受困者',
    character: const Character(name: '受困者'),
    location: hall,
  );

  final tunnels = <Tunnel>[
    Tunnel(detective),
    Tunnel(murderer),
    Tunnel(victim),
  ];
  final state = GameState(
    players: <Player>[detective, murderer, victim],
    locations: <Location>[hall, room],
  );
  final engine = GameEngine(state, tunnels: tunnels);

  engine.setup();
  for (final tunnel in tunnels) {
    tunnel.input.add('确认');
  }
  await engine.runSetup();
  await engine.commitMurder(murderer, victim, '刀杀', hall);
  await engine.dawnAnnouncement();
  await engine.beginFreeMove(detective, room);
  await engine.beginVote(detective, murderer);
  await engine.runFreeMove();
  await engine.runVote();
  engine.finishIfNeeded();

  for (final line in state.log.entries) {
    print(line);
  }
}
