/// Represents a single soccer game stored in the application's database.
///
/// A game consists of a date, the identifier of the stadium where it is played,
/// and the identifiers of both participating teams. All identifiers are stored
/// as text to match the values entered by the user.
class Game {
  /// The auto‑incremented primary key assigned by the database.
  ///
  /// This value is `null` for games that have not yet been inserted.
  final int? id;

  /// The date of the game in ISO format (`yyyy-MM-dd`).
  final String date;

  /// The identifier of the stadium where the game is played.
  final String stadiumId;

  /// The identifier of the home team.
  final String homeTeamId;

  /// The identifier of the away team.
  final String awayTeamId;

  /// Creates a new [Game] instance.
  ///
  /// The [id] is optional and typically omitted when creating a new game
  /// before insertion into the database.
  Game({
    this.id,
    required this.date,
    required this.stadiumId,
    required this.homeTeamId,
    required this.awayTeamId,
  });

  /// Converts this game into a map compatible with the `games` table schema.
  ///
  /// The returned map can be passed directly to SQLite insert or update
  /// operations.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date,
      'stadiumId': stadiumId,
      'homeTeamId': homeTeamId,
      'awayTeamId': awayTeamId,
    };
  }

  /// Creates a [Game] instance from a database row.
  ///
  /// The [map] must contain keys matching the `games` table columns.
  factory Game.fromMap(Map<String, dynamic> map) {
    return Game(
      id: map['id'] as int?,
      date: map['date'] as String,
      stadiumId: map['stadiumId'] as String,
      homeTeamId: map['homeTeamId'] as String,
      awayTeamId: map['awayTeamId'] as String,
    );
  }

  /// Returns a new [Game] with updated fields.
  ///
  /// This method is used when editing an existing game while keeping the
  /// original instance immutable.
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
