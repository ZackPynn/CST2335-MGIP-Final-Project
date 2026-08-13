/// The name of the SQLite table used to store game records.
const String gamesTableName = 'games';

/// The SQL statement required to create the `games` table.
///
/// This table stores the date of the game, the stadium identifier,
/// and the identifiers of both participating teams. All identifiers
/// are stored as text to match the values entered by the user.
const String createGamesTable = '''
CREATE TABLE IF NOT EXISTS $gamesTableName (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  date TEXT NOT NULL,
  stadiumId TEXT NOT NULL,
  homeTeamId TEXT NOT NULL,
  awayTeamId TEXT NOT NULL
);
''';
