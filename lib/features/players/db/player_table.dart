/// SQL / creating the players table.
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
