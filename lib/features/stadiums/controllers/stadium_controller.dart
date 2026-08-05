import '../models/stadium.dart';
import '../data/stadium_dao.dart';

/// A controller that provides high‑level operations for managing
/// [Stadium] entities.
///
/// This class acts as the bridge between the UI layer and the
/// underlying database access layer. It exposes clean, structured
/// methods for CRUD operations so that widgets never interact with
/// raw SQL or database logic directly.
class StadiumController {
  /// The data access object responsible for performing all stadium
  /// database operations such as insert, update, delete, and queries.
  final StadiumDao _dao;

  /// Creates a new [StadiumController] using the provided [StadiumDao].
  ///
  /// The DAO handles low‑level database interactions, while this
  /// controller provides a simplified API for the UI.
  StadiumController(this._dao);

  /// Retrieves all stadiums stored in the database.
  ///
  /// Returns a list of [Stadium] objects. If no stadiums exist,
  /// an empty list is returned.
  Future<List<Stadium>> getAllStadiums() async {
    return await _dao.getAllStadiums();
  }

  /// Retrieves a single stadium by its unique [id].
  ///
  /// Returns the matching [Stadium] if found, or `null` if no stadium
  /// exists with the given ID.
  Future<Stadium?> getStadiumById(int id) async {
    return await _dao.getStadiumById(id);
  }

  /// Inserts a new [stadium] into the database.
  ///
  /// Returns the auto‑generated ID of the newly inserted stadium.
  Future<int> addStadium(Stadium stadium) async {
    return await _dao.insertStadium(stadium);
  }

  /// Updates an existing [stadium] in the database.
  ///
  /// The [stadium] must contain a valid [Stadium.id] that already
  /// exists in the database. Returns the number of rows affected.
  Future<int> updateStadium(Stadium stadium) async {
    return await _dao.updateStadium(stadium);
  }

  /// Deletes the stadium with the given [id] from the database.
  ///
  /// Returns the number of rows removed (typically `1` if successful).
  Future<int> deleteStadium(int id) async {
    return await _dao.deleteStadium(id);
  }
}
