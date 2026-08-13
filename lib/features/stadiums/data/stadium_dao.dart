import 'package:sqflite/sqflite.dart';
import '../models/stadium.dart';
import 'stadium_table.dart';

/// Provides all SQLite operations for managing [Stadium] records.
///
/// This data access object encapsulates creation, retrieval, updating,
/// and deletion of stadium entries. It interacts directly with the
/// database and converts raw rows into strongly typed [Stadium] objects.
class StadiumDao {
  /// The active SQLite database connection used for all operations.
  final Database db;

  /// Creates a new DAO instance bound to the provided [db] connection.
  StadiumDao(this.db);

  /// Inserts a new [stadium] into the database.
  ///
  /// Returns the auto‑generated identifier assigned to the inserted row.
  /// Existing rows with conflicting identifiers are replaced.
  Future<int> insertStadium(Stadium stadium) async {
    return await db.insert(
      StadiumTable.tableName,
      stadium.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Updates an existing [stadium] in the database.
  ///
  /// The stadium must contain a valid identifier. Returns the number of
  /// affected rows, typically `1` when the update succeeds.
  ///
  /// Throws an [ArgumentError] if the stadium does not have an identifier.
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

  /// Deletes the stadium associated with the given [id].
  ///
  /// Returns the number of removed rows, typically `1` when successful.
  Future<int> deleteStadium(int id) async {
    return await db.delete(
      StadiumTable.tableName,
      where: '${StadiumTable.colId} = ?',
      whereArgs: [id],
    );
  }

  /// Retrieves the stadium associated with the given [id].
  ///
  /// Returns a [Stadium] if found, or `null` if no matching record exists.
  Future<Stadium?> getStadiumById(int id) async {
    final results = await db.query(
      StadiumTable.tableName,
      where: '${StadiumTable.colId} = ?',
      whereArgs: [id],
    );

    if (results.isEmpty) {
      return null;
    }

    return Stadium.fromMap(results.first);
  }

  /// Retrieves all stored stadiums from the database.
  ///
  /// Returns a list of [Stadium] objects. If no stadiums exist, an empty list
  /// is returned.
  Future<List<Stadium>> getAllStadiums() async {
    final results = await db.query(StadiumTable.tableName);
    return results.map((map) => Stadium.fromMap(map)).toList();
  }
}
