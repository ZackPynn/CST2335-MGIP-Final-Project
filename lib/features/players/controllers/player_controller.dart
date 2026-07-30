import '../db/player_dao.dart';
import '../models/player.dart';

/// Controls player data flow between UI and database.
class PlayerController {
  final PlayerDao dao;

  PlayerController(this.dao);

  Future<List<Player>> loadPlayers() => dao.getPlayers();

  Future<void> addPlayer(Player p) => dao.insertPlayer(p);

  Future<void> updatePlayer(Player p) => dao.updatePlayer(p);

  Future<void> deletePlayer(int id) => dao.deletePlayer(id);
}
