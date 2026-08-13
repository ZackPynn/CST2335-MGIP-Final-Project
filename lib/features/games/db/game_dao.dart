import 'package:sqflite/sqflite.dart';
import '../models/game.dart';
import 'game_table.dart';

/// Provides all SQLite operations for managing [Game] records.
///
/// This data access object encapsulates creation, retrieval, updating,
/// and deletion of game entries. It interacts directly with the database
/// and converts raw rows into strongly typed [Game] objects.
class GameDao {
  /// The active SQLite database connection used for all operations.
  final Database db;

  /// Creates a new DAO instance bound to the provided [db] connection.
  GameDao(this.db);

  /// Ensures the `games` table exists by executing its creation SQL.
  ///
  /// This method is safe to call multiple times and is useful when the
  /// database may have been initialized by another feature.
  Future<void> ensureTable() async {
    await db.execute(createGamesTable);
  }

  /// Inserts a new [game] into the database.
  ///
  /// Returns the auto‑generated identifier assigned to the inserted row.
  Future<int> insertGame(Game game) async {
    return await db.insert(gamesTableName, game.toMap());
  }

  /// Retrieves all stored games ordered by date and identifier.
  ///
  /// Returns a list of [Game] objects reconstructed from database rows.
  Future<List<Game>> getGames() async {
    final rows = await db.query(
      gamesTableName,
      orderBy: 'date DESC, id DESC',
    );
    return rows.map((row) => Game.fromMap(row)).toList();
  }

  /// Updates an existing [game] in the database.
  ///
  /// The game must contain a valid identifier. Returns the number of
  /// affected rows, typically `1` when the update succeeds.
  Future<int> updateGame(Game game) async {
    return await db.update(
      gamesTableName,
      game.toMap(),
      where: 'id = ?',
      whereArgs: [game.id],
    );
  }

  /// Deletes the game associated with the given [id].
  ///
  /// Returns the number of removed rows, typically `1` when successful.
  Future<int> deleteGame(int id) async {
    return await db.delete(
      gamesTableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
