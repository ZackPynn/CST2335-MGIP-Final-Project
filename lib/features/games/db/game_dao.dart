import 'package:sqflite/sqflite.dart';
import '../models/game.dart';
import 'game_table.dart';

/// Data Access Object (DAO) that performs every SQLite operation for [Game]
/// objects: create, read, update and delete.
///
/// The DAO owns its own table. Calling [ensureTable] creates the `games` table
/// if it does not already exist, so the Games feature works on a fresh install
/// and on a database that was first created by another feature, without editing
/// the shared database setup.
class GameDao {
  /// The open database connection shared across the app.
  final Database db;

  /// Creates a DAO around an already-open [db].
  GameDao(this.db);

  /// Creates the `games` table if it is missing. Safe to call repeatedly.
  Future<void> ensureTable() async {
    await db.execute(createGamesTable);
  }

  /// Inserts [game] and returns the new auto-generated row id.
  Future<int> insertGame(Game game) async {
    return await db.insert(gamesTableName, game.toMap());
  }

  /// Returns every stored game, most recent date first.
  Future<List<Game>> getGames() async {
    final rows = await db.query(gamesTableName, orderBy: 'date DESC, id DESC');
    return rows.map((row) => Game.fromMap(row)).toList();
  }

  /// Saves changes to an existing [game] (matched by its [Game.id]) and returns
  /// the number of rows affected.
  Future<int> updateGame(Game game) async {
    return await db.update(
      gamesTableName,
      game.toMap(),
      where: 'id = ?',
      whereArgs: [game.id],
    );
  }

  /// Deletes the game with the given [id] and returns the number of rows
  /// removed.
  Future<int> deleteGame(int id) async {
    return await db.delete(
      gamesTableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
