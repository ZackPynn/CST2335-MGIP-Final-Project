import 'package:sqflite/sqflite.dart';
import '../models/stadium.dart';
import 'stadium_table.dart';

/// Provides data access operations for the Stadium table.
///
/// The [StadiumDao] class handles all CRUD operations related to
/// stadium records in the SQLite database. It converts between
/// [Stadium] objects and database rows, ensuring a clean separation
/// between the data layer and business logic.
class StadiumDao {
  /// The SQLite database instance used for executing queries.
  final Database db;

  /// Creates a new [StadiumDao] with the provided database instance.
  StadiumDao(this.db);

  /// Inserts a new [Stadium] record into the database.
  ///
  /// Returns the newly generated stadium ID.
  Future<int> insertStadium(Stadium stadium) async {
    return await db.insert(
      StadiumTable.tableName,
      stadium.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Updates an existing [Stadium] record in the database.
  ///
  /// The [stadium] must contain a valid [Stadium.id] value.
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

  /// Deletes a stadium record from the database using its ID.
  Future<int> deleteStadium(int id) async {
    return await db.delete(
      StadiumTable.tableName,
      where: '${StadiumTable.colId} = ?',
      whereArgs: [id],
    );
  }

  /// Retrieves a single [Stadium] record by its ID.
  ///
  /// Returns `null` if no matching stadium is found.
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

  /// Retrieves all stadium records from the database.
  ///
  /// Returns a list of [Stadium] objects.
  Future<List<Stadium>> getAllStadiums() async {
    final List<Map<String, dynamic>> results =
    await db.query(StadiumTable.tableName);

    return results.map((map) => Stadium.fromMap(map)).toList();
  }
}
