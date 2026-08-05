/// Defines the Stadium table structure used within the SQLite database.
///
/// The [StadiumTable] class provides constants for the table name and
/// column names, along with the SQL statement required to create the
/// stadium table. This ensures consistent usage of identifiers across
/// the data layer and prevents typos in SQL queries.
class StadiumTable {
  /// The name of the stadium table in the database.
  static const String tableName = 'stadiums';

  /// Column name for the stadium's unique identifier.
  static const String colId = 'id';

  /// Column name for the stadium's name.
  static const String colName = 'name';

  /// Column name for the stadium's location.
  static const String colLocation = 'location';

  /// Column name for the stadium's seating capacity.
  static const String colCapacity = 'capacity';

  /// Column name for the optional image path used for UI display.
  static const String colImagePath = 'imagePath';

  /// Column name for the year the stadium was built.
  static const String colYearBuilt = 'yearBuilt';

  /// SQL statement used to create the stadium table.
  ///
  /// This table stores basic information about stadiums, including
  /// their name, location, seating capacity, image path, and the
  /// year the stadium was constructed.
  static const String createTable = '''
    CREATE TABLE $tableName (
      $colId INTEGER PRIMARY KEY AUTOINCREMENT,
      $colName TEXT NOT NULL,
      $colLocation TEXT NOT NULL,
      $colCapacity INTEGER NOT NULL,
      $colImagePath TEXT,
      $colYearBuilt INTEGER NOT NULL
    );
  ''';
}
