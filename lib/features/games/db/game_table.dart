/// The name of the SQLite table that stores soccer games.
const String gamesTableName = 'games';

/// SQL statement that creates the [gamesTableName] table.
///
/// `IF NOT EXISTS` lets the Games feature create its own table on demand
/// without clashing with tables created by the other features that share the
/// same database file. Identifiers are stored as `TEXT` to match the values the
/// user types into the form.
const String createGamesTable = '''
CREATE TABLE IF NOT EXISTS $gamesTableName (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  date TEXT NOT NULL,
  stadiumId TEXT NOT NULL,
  homeTeamId TEXT NOT NULL,
  awayTeamId TEXT NOT NULL
);
''';
