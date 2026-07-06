part of black_blizzard;

/// The mutable global state for one match.
class GameState {
  GameState({
    List<Player>? players,
    List<Location>? locations,
    this.phase = Phase.setup,
  })  : players = players ?? <Player>[],
        locations = locations ?? <Location>[];

  final List<Player> players;
  final List<Location> locations;
  Phase phase;
  bool murderSucceeded = false;
  bool vampireLineTriggered = false;
  CrimeInfo? lastCrime;
  final Log log = Log.instance;

  Player? playerByName(String name) {
    for (final player in players) {
      if (player.name == name) {
        return player;
      }
    }
    return null;
  }

  Location? locationByName(String name) {
    for (final location in locations) {
      if (location.name == name) {
        return location;
      }
    }
    return null;
  }

  Location? defaultLocation() {
    for (final location in locations) {
      if (location.isDefault) {
        return location;
      }
    }
    return locations.isEmpty ? null : locations.first;
  }
}
