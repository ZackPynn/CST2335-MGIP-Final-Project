/// Represents a soccer player stored in the database.
class Player {
  final int? id;
  final String firstName;
  final String lastName;
  final String address;
  final String dateOfBirth;
  final String teamId;

  Player({
    this.id,
    required this.firstName,
    required this.lastName,
    required this.address,
    required this.dateOfBirth,
    required this.teamId,
  });

  /// Converts a Player object into a Map for SQLite storage.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'address': address,
      'dob': dateOfBirth,      // MUST MATCH DB COLUMN
      'teamId': teamId,
    };
  }

  /// Creates a Player object from a SQLite row.
  factory Player.fromMap(Map<String, dynamic> map) {
    return Player(
      id: map['id'],
      firstName: map['firstName'],
      lastName: map['lastName'],
      address: map['address'],
      dateOfBirth: map['dob'], // MUST MATCH DB COLUMN
      teamId: map['teamId'],
    );
  }
}
