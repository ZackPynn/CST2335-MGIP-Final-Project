import 'package:sqflite/sqflite.dart';
import '../models/player.dart';

/// A Data Access Object (DAO) responsible for performing all
/// database operations related to the [Player] model.
///
/// This class abstracts the underlying SQL queries and provides
/// simple methods for inserting, retrieving, updating, and deleting
/// player records.
class PlayerDao {
  /// The active SQLite [Database] instance used to execute queries.
  final Database db;

  /// Creates a new [PlayerDao] using the provided SQLite [db] instance.
  PlayerDao(this.db);

  /// Inserts a new [Player] into the `players` table.
  ///
  /// Returns the generated row ID of the inserted player.
  Future<int> insertPlayer(Player p) async {
    return await db.insert('players', p.toMap());
  }

  /// Retrieves all players stored in the `players` table.
  ///
  /// Returns a list of [Player] objects created from the database rows.
  Future<List<Player>> getPlayers() async {
    final List<Map<String, dynamic>> rows = await db.query('players');
    return rows.map((row) => Player.fromMap(row)).toList();
  }

  /// Updates an existing [Player] record in the database.
  ///
  /// The [p] parameter must contain a valid `id` so the correct row
  /// can be located and updated.
  ///
  /// Returns the number of rows affected (should be 1).
  Future<int> updatePlayer(Player p) async {
    return await db.update(
      'players',
      p.toMap(),
      where: 'id = ?',
      whereArgs: [p.id],
    );
  }

  /// Deletes a player from the `players` table using their unique [id].
  ///
  /// Returns the number of rows removed (should be 1).
  Future<int> deletePlayer(int id) async {
    return await db.delete(
      'players',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
