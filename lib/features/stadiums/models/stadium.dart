/// Represents a stadium stored in the application's database.
///
/// A stadium contains identifying information, location details,
/// seating capacity, an optional image path for UI display, and the
/// year it was constructed. This model supports conversion to and
/// from map structures for SQLite operations.
class Stadium {
  /// The auto‑incremented identifier assigned by the database.
  ///
  /// This value is `null` for stadiums that have not yet been inserted.
  final int? id;

  /// The name of the stadium.
  final String name;

  /// The location or address of the stadium.
  final String location;

  /// The seating capacity of the stadium.
  final int capacity;

  /// Optional path to an image representing the stadium.
  ///
  /// This value may be `null` if no image is provided.
  final String? imagePath;

  /// The year the stadium was constructed.
  final int yearBuilt;

  /// Creates a new [Stadium] instance.
  ///
  /// The [id] is optional for new stadiums. The [imagePath] may be omitted
  /// when no image is available.
  Stadium({
    this.id,
    required this.name,
    required this.location,
    required this.capacity,
    required this.yearBuilt,
    this.imagePath,
  });

  /// Converts this stadium into a map compatible with the `stadiums` table.
  ///
  /// The returned map can be passed directly to SQLite insert or update
  /// operations.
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

  /// Creates a [Stadium] instance from a database row.
  ///
  /// The [map] must contain keys matching the `stadiums` table columns.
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
