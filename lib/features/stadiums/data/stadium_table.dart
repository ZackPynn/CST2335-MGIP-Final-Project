/// Defines the schema and identifiers for the stadiums table.
///
/// This class centralizes all table and column names used throughout the
/// stadium data layer, ensuring consistency across SQL queries and preventing
/// typographical errors. It also provides the SQL statement required to create
/// the stadiums table during database initialization.
class StadiumTable {
  /// The name of the stadiums table in the SQLite database.
  static const String tableName = 'stadiums';

  /// Column name for the stadium's unique identifier.
  static const String colId = 'id';

  /// Column name for the stadium's name.
  static const String colName = 'name';

  /// Column name for the stadium's location or address.
  static const String colLocation = 'location';

  /// Column name for the stadium's seating capacity.
  static const String colCapacity = 'capacity';

  /// Column name for an optional image path used for UI display.
  static const String colImagePath = 'imagePath';

  /// Column name for the year the stadium was constructed.
  static const String colYearBuilt = 'yearBuilt';

  /// SQL statement used to create the stadiums table.
  ///
  /// The table stores essential information about each stadium, including
  /// its name, location, seating capacity, optional image path, and the
  /// year it was built. The primary key is an auto‑incrementing integer.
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
