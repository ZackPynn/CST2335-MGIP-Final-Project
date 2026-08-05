/// Represents a Stadium entity within the application.
///
/// The [Stadium] model defines the core data structure used throughout
/// the Stadium feature. It includes fields for identification, naming,
/// location, capacity, an optional image path for UI display, and the
/// year the stadium was built.
///
/// This model supports conversion to and from `Map<String, dynamic>`
/// to allow seamless integration with SQLite database operations.
class Stadium {
  /// The unique identifier for the stadium.
  final int? id;

  /// The name of the stadium.
  final String name;

  /// The city or region where the stadium is located.
  final String location;

  /// The seating capacity of the stadium.
  final int capacity;

  /// Optional path to an image asset representing the stadium.
  final String? imagePath;

  /// The year the stadium was built.
  final int yearBuilt;

  /// Creates a new [Stadium] instance.
  ///
  /// The [id] may be `null` when creating a new stadium before it is
  /// inserted into the database. The [imagePath] is optional and may
  /// be used for UI display purposes. The [yearBuilt] must always be
  /// provided and represents the construction year of the stadium.
  Stadium({
    this.id,
    required this.name,
    required this.location,
    required this.capacity,
    required this.yearBuilt,
    this.imagePath,
  });

  /// Converts this [Stadium] instance into a `Map<String, dynamic>`.
  ///
  /// This is used when inserting or updating stadium records in the
  /// SQLite database.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'capacity': capacity,
      'imagePath': imagePath,
      'yearBuilt': yearBuilt,
    };
  }

  /// Creates a [Stadium] instance from a `Map<String, dynamic>`.
  ///
  /// This is used when retrieving stadium records from the database.
  factory Stadium.fromMap(Map<String, dynamic> map) {
    return Stadium(
      id: map['id'] as int?,
      name: map['name'] as String,
      location: map['location'] as String,
      capacity: map['capacity'] as int,
      imagePath: map['imagePath'] as String?,
      yearBuilt: map['yearBuilt'] as int,
    );
  }
}
