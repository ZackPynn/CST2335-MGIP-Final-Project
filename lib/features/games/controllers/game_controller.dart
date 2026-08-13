import '../db/game_dao.dart';
import '../models/game.dart';

/// Provides high‑level operations for managing [Game] entities.
///
/// This controller acts as an intermediary between the UI layer and the
/// underlying [GameDao], ensuring that widgets never interact with the
/// database directly. It exposes simple methods for loading, inserting,
/// updating, and deleting game records.
class GameController {
  /// The data access object responsible for all game persistence operations.
  final GameDao dao;

  /// Creates a new controller backed by the provided [dao].
  GameController(this.dao);

  /// Retrieves all stored games from the database.
  ///
  /// Returns a list of [Game] objects ordered by date and identifier.
  Future<List<Game>> loadGames() => dao.getGames();

  /// Inserts a new [game] into the database.
  ///
  /// The game must contain valid values for all required fields.
  Future<void> addGame(Game game) => dao.insertGame(game);

  /// Updates an existing [game] in the database.
  ///
  /// The game must contain a valid identifier corresponding to an existing row.
  Future<void> updateGame(Game game) => dao.updateGame(game);

  /// Deletes the game associated with the given [id].
  ///
  /// Removes the corresponding row from the database permanently.
  Future<void> deleteGame(int id) => dao.deleteGame(id);
}
