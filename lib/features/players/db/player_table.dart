/// SQL statement used to create the `players` table in the database.
///
/// The table stores all player information required by the application,
/// including personal details and team assignment. The `id` column is
/// an auto-incrementing primary key used to uniquely identify each player.
const String createPlayersTable = '''
CREATE TABLE players (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  firstName TEXT NOT NULL,
  lastName TEXT NOT NULL,
  address TEXT NOT NULL,
  dob TEXT NOT NULL,
  teamId TEXT NOT NULL
);
''';
