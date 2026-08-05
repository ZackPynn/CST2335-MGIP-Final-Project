import 'package:sqflite/sqflite.dart';
import '../models/stadium.dart';
import 'stadium_table.dart';

/// A data access object (DAO) responsible for performing all
/// database operations related to [Stadium] records.
///
/// This class provides a clean abstraction over raw SQL queries,
/// converting between database rows and strongly‑typed [Stadium]
/// objects. It is used by the controller layer to keep database
/// logic separate from UI and business logic.
class StadiumDao {
  /// The SQLite database instance used to execute all stadium queries.
  final Database db;

  /// Creates a new [StadiumDao] using the provided SQLite [db] instance.
  ///
  /// The DAO does not manage database creation or schema setup; it
  /// strictly performs CRUD operations on the stadium table.
  StadiumDao(this.db);

  /// Inserts a new [stadium] into the database.
  ///
  /// Returns the auto‑generated ID of the newly inserted stadium.
  /// If a conflict occurs, the existing row is replaced.
  Future<int> insertStadium(Stadium stadium) async {
    return await db.insert(
      StadiumTable.tableName,
      stadium.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Updates an existing [stadium] record in the database.
  ///
  /// The [stadium] must contain a valid [Stadium.id] value.
  /// Returns the number of rows affected (typically `1`).
  ///
  /// Throws an [ArgumentError] if the stadium has no ID.
  Future<int> updateStadium(Stadium stadium) async {
    if (stadium.id == null) {
      throw ArgumentError('Cannot update a stadium without an ID.');
    }

    return await db.update(
      StadiumTable.tableName,
      stadium.toMap(),
      where: '${StadiumTable.colId} = ?',
      whereArgs: [stadium.id],
    );
  }

  /// Deletes the stadium with the given [id] from the database.
  ///
  /// Returns the number of rows removed (typically `1`).
  Future<int> deleteStadium(int id) async {
    return await db.delete(
      StadiumTable.tableName,
      where: '${StadiumTable.colId} = ?',
      whereArgs: [id],
    );
  }

  /// Retrieves a single stadium record by its unique [id].
  ///
  /// Returns a [Stadium] object if found, or `null` if no matching
  /// record exists in the database.
  Future<Stadium?> getStadiumById(int id) async {
    final List<Map<String, dynamic>> results = await db.query(
      StadiumTable.tableName,
      where: '${StadiumTable.colId} = ?',
      whereArgs: [id],
    );

    if (results.isEmpty) {
      return null;
    }

    return Stadium.fromMap(results.first);
  }

  /// Retrieves all stadium records stored in the database.
  ///
  /// Returns a list of [Stadium] objects. If the table is empty,
  /// an empty list is returned.
  Future<List<Stadium>> getAllStadiums() async {
    final List<Map<String, dynamic>> results =
    await db.query(StadiumTable.tableName);

    return results.map((map) => Stadium.fromMap(map)).toList();
  }
}
