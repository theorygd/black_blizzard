part of black_blizzard;

/// Base action type. The engine owns action creation and execution.
abstract class Action {
  const Action(this.actor);

  final Player actor;

  String get type;

  ActionResult resolve(GameState state);
}

class MoveAction extends Action {
  const MoveAction(super.actor, this.destination);

  final Location destination;

  @override
  String get type => 'move';

  @override
  ActionResult resolve(GameState state) {
    if (!actor.alive) {
      state.log.write('移动失败：玩家已出局');
      return const ActionResult.blocked('玩家已出局');
    }
    if (actor.normalMoves + actor.extraMoves <= 0) {
      state.log.write('移动失败：没有剩余移动次数');
      return const ActionResult.blocked('没有剩余移动次数');
    }
    final resolvedDestination = _ensureCapacity(state, destination);
    actor.location = resolvedDestination;
    if (actor.extraMoves > 0) {
      actor.extraMoves -= 1;
    } else {
      actor.normalMoves -= 1;
    }
    state.log.write('移动成功：${actor.name} -> ${resolvedDestination.name}');
    return ActionResult.modified(
      <String, Object?>{'destination': resolvedDestination.name},
      message: '移动成功',
    );
  }
}

class MurderAction extends Action {
  const MurderAction(
    super.actor, {
    required this.method,
    required this.victim,
    required this.murderLocation,
  });

  final String method;
  final Player victim;
  final Location murderLocation;

  @override
  String get type => 'murder';

  @override
  ActionResult resolve(GameState state) {
    if (!actor.alive) {
      state.log.write('作案失败：凶手已出局');
      return const ActionResult.blocked('凶手已出局');
    }
    if (!victim.alive) {
      state.log.write('作案失败：目标已出局');
      return const ActionResult.blocked('目标已出局');
    }
    victim.alive = false;
    final crime = CrimeInfo(
      victim: victim.name,
      method: method,
      murderLocation: murderLocation.name,
      deathLocation: murderLocation.name,
    );
    state.lastCrime = crime;
    state.murderSucceeded = true;
    state.log.write('作案成功：${actor.name} -> ${victim.name}');
    return ActionResult.modified(<String, Object?>{'crime': crime}, message: '作案成功');
  }
}

class VoteAction extends Action {
  const VoteAction(super.actor, this.target);

  final Player? target;

  @override
  String get type => 'vote';

  @override
  ActionResult resolve(GameState state) {
    state.log.write('公决记录：${actor.name} -> ${target?.name ?? '弃权'}');
    return const ActionResult.allowed();
  }
}

Location _ensureCapacity(GameState state, Location destination) {
  final count = state.players.where((player) => player.location.name == destination.name && player.alive).length;
  if (count < destination.capacity) {
    return destination;
  }
  final fallback = state.defaultLocation();
  state.log.write('移动满员：${destination.name}，回退到${fallback?.name ?? '无默认地点'}');
  return fallback ?? destination;
}
