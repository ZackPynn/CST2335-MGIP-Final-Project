import '../db/game_dao.dart';
import '../models/game.dart';

/// Sits between the Games screens and the [GameDao], exposing simple,
/// intention-revealing methods to the UI so the widgets never talk to the
/// database directly.
class GameController {
  /// The data access object used for all persistence.
  final GameDao dao;

  /// Creates a controller backed by [dao].
  GameController(this.dao);

  /// Loads every game from the database for the list view.
  Future<List<Game>> loadGames() => dao.getGames();

  /// Adds a brand-new [game] to the database.
  Future<void> addGame(Game game) => dao.insertGame(game);

  /// Persists edits made to an existing [game].
  Future<void> updateGame(Game game) => dao.updateGame(game);

  /// Removes the game identified by [id] from the database.
  Future<void> deleteGame(int id) => dao.deleteGame(id);
}
