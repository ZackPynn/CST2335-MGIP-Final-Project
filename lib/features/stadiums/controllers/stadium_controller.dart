import '../models/stadium.dart';
import '../data/stadium_dao.dart';

/// Provides high-level operations for managing Stadium entities.
///
/// The [StadiumController] acts as an intermediary between the UI layer
/// and the underlying database access layer. It delegates CRUD operations
/// to the [StadiumDao] while ensuring that UI components interact only
/// with clean, structured methods rather than raw SQL or database calls.
///
/// This controller helps maintain separation of concerns and keeps
/// business logic centralized.
class StadiumController {
  /// The data access object responsible for stadium database operations.
  final StadiumDao _dao;

  /// Creates a new [StadiumController] with the provided [StadiumDao].
  StadiumController(this._dao);

  /// Retrieves all stadiums from the database.
  ///
  /// Returns a list of [Stadium] objects.
  Future<List<Stadium>> getAllStadiums() async {
    return await _dao.getAllStadiums();
  }

  /// Retrieves a single stadium by its ID.
  ///
  /// Returns a [Stadium] if found, or `null` otherwise.
  Future<Stadium?> getStadiumById(int id) async {
    return await _dao.getStadiumById(id);
  }

  /// Inserts a new stadium into the database.
  ///
  /// Returns the newly generated stadium ID.
  Future<int> addStadium(Stadium stadium) async {
    return await _dao.insertStadium(stadium);
  }

  /// Updates an existing stadium in the database.
  ///
  /// The [stadium] must contain a valid [Stadium.id].
  Future<int> updateStadium(Stadium stadium) async {
    return await _dao.updateStadium(stadium);
  }

  /// Deletes a stadium from the database using its ID.
  Future<int> deleteStadium(int id) async {
    return await _dao.deleteStadium(id);
  }
}
