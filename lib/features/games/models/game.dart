/// Represents a single soccer game (a match between two teams at a stadium
/// on a given date) as stored in the application's SQLite database.
///
/// Every field except [id] is required by the assignment: a game is defined by
/// its [date], the [stadiumId] where it is played, and the two competing teams
/// ([homeTeamId] and [awayTeamId]). Identifiers are stored as text so they match
/// the free-form "ID number" the user types on the form.
class Game {
  /// The auto-incremented primary key. `null` for a game that has not been
  /// inserted into the database yet.
  final int? id;

  /// The date the game is played, stored in ISO format (`yyyy-MM-dd`) so it can
  /// be sorted and re-formatted for different languages.
  final String date;

  /// The ID number of the stadium that hosts the game.
  final String stadiumId;

  /// The ID number of the home team.
  final String homeTeamId;

  /// The ID number of the away (visiting) team.
  final String awayTeamId;

  /// Creates a [Game]. [id] is omitted for new games and supplied by the
  /// database on insert.
  Game({
    this.id,
    required this.date,
    required this.stadiumId,
    required this.homeTeamId,
    required this.awayTeamId,
  });

  /// Converts this [Game] into a map whose keys match the `games` table columns
  /// so it can be handed directly to sqflite's `insert`/`update`.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date,
      'stadiumId': stadiumId,
      'homeTeamId': homeTeamId,
      'awayTeamId': awayTeamId,
    };
  }

  /// Rebuilds a [Game] from a database row returned by a query.
  factory Game.fromMap(Map<String, dynamic> map) {
    return Game(
      id: map['id'] as int?,
      date: map['date'] as String,
      stadiumId: map['stadiumId'] as String,
      homeTeamId: map['homeTeamId'] as String,
      awayTeamId: map['awayTeamId'] as String,
    );
  }

  /// Returns a copy of this game with the given fields replaced. Used when the
  /// user edits an existing game so the original object stays immutable.
  Game copyWith({
    int? id,
    String? date,
    String? stadiumId,
    String? homeTeamId,
    String? awayTeamId,
  }) {
    return Game(
      id: id ?? this.id,
      date: date ?? this.date,
      stadiumId: stadiumId ?? this.stadiumId,
      homeTeamId: homeTeamId ?? this.homeTeamId,
      awayTeamId: awayTeamId ?? this.awayTeamId,
    );
  }
}
