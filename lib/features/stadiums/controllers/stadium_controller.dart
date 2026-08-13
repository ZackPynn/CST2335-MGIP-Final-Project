import '../models/stadium.dart';
import '../data/stadium_dao.dart';

/// Provides high‑level operations for managing [Stadium] entities.
///
/// This controller acts as an intermediary between the UI layer and the
/// underlying [StadiumDao], ensuring that widgets never interact directly
/// with database logic. It exposes simple methods for loading, inserting,
/// updating, and deleting stadium records.
class StadiumController {
  /// The data access object responsible for all stadium persistence operations.
  final StadiumDao _dao;

  /// Creates a new controller backed by the provided [StadiumDao].
  StadiumController(this._dao);

  /// Retrieves all stored stadiums from the database.
  ///
  /// Returns a list of [Stadium] objects. If no stadiums exist, an empty list
  /// is returned.
  Future<List<Stadium>> getAllStadiums() async {
    return await _dao.getAllStadiums();
  }

  /// Retrieves the stadium associated with the given [id].
  ///
  /// Returns a [Stadium] if found, or `null` if no matching record exists.
  Future<Stadium?> getStadiumById(int id) async {
    return await _dao.getStadiumById(id);
  }

  /// Inserts a new [stadium] into the database.
  ///
  /// Returns the auto‑generated identifier assigned to the inserted row.
  Future<int> addStadium(Stadium stadium) async {
    return await _dao.insertStadium(stadium);
  }

  /// Updates an existing [stadium] in the database.
  ///
  /// The stadium must contain a valid identifier. Returns the number of
  /// affected rows, typically `1` when the update succeeds.
  Future<int> updateStadium(Stadium stadium) async {
    return await _dao.updateStadium(stadium);
  }

  /// Deletes the stadium associated with the given [id].
  ///
  /// Returns the number of removed rows, typically `1` when successful.
  Future<int> deleteStadium(int id) async {
    return await _dao.deleteStadium(id);
  }
}
