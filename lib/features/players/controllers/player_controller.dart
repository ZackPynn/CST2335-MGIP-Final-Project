import '../db/player_dao.dart';
import '../models/player.dart';

/// A controller responsible for managing player-related operations.
///
/// This class acts as the middle layer between the UI and the database.
/// It exposes high-level methods for loading, inserting, updating,
/// and deleting players without exposing database logic directly.
class PlayerController {
  /// The Data Access Object used to perform database operations
  /// for the `Player` model.
  final PlayerDao dao;

  /// Creates a new [PlayerController] with the given [PlayerDao].
  ///
  /// The DAO is injected so the controller can remain testable and
  /// independent from the underlying database implementation.
  PlayerController(this.dao);

  /// Loads all players from the database.
  ///
  /// Returns a [Future] that completes with a list of [Player] objects.
  Future<List<Player>> loadPlayers() => dao.getPlayers();

  /// Inserts a new [Player] into the database.
  ///
  /// The [p] parameter must contain valid player data.
  Future<void> addPlayer(Player p) => dao.insertPlayer(p);

  /// Updates an existing [Player] in the database.
  ///
  /// The [p] parameter must include the player's `id` so the DAO
  /// can locate and update the correct record.
  Future<void> updatePlayer(Player p) => dao.updatePlayer(p);

  /// Deletes a player from the database using their unique [id].
  ///
  /// The [id] must correspond to an existing player record.
  Future<void> deletePlayer(int id) => dao.deletePlayer(id);
}
