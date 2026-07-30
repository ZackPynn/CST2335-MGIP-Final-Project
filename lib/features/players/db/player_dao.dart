import 'package:sqflite/sqflite.dart';
import '../models/player.dart';

/// Handles all database operations for Player objects.
class PlayerDao {
  final Database db;

  PlayerDao(this.db);

  Future<int> insertPlayer(Player p) async {
    return await db.insert('players', p.toMap());
  }

  Future<List<Player>> getPlayers() async {
    final List<Map<String, dynamic>> rows = await db.query('players');
    return rows.map((row) => Player.fromMap(row)).toList();
  }

  Future<int> updatePlayer(Player p) async {
    return await db.update(
      'players',
      p.toMap(),
      where: 'id = ?',
      whereArgs: [p.id],
    );
  }

  Future<int> deletePlayer(int id) async {
    return await db.delete(
      'players',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
