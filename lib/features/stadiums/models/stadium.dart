/// A data model representing a stadium within the application.
///
/// The [Stadium] class defines the core structure used throughout the
/// stadium feature. It stores identifying information, location details,
/// seating capacity, an optional image path for UI display, and the year
/// the stadium was constructed.
///
/// This model also supports conversion to and from `Map<String, dynamic>`
/// to enable seamless integration with SQLite database operations.
class Stadium {
  /// The unique identifier for the stadium.
  ///
  /// This value is `null` when creating a new stadium before it is
  /// inserted into the database. Once stored, the database assigns
  /// an auto‑incrementing ID.
  final int? id;

  /// The name of the stadium.
  final String name;

  /// The city or region where the stadium is located.
  final String location;

  /// The seating capacity of the stadium.
  final int capacity;

  /// Optional path to an image asset or file representing the stadium.
  ///
  /// This value may be `null` if no image is provided.
  final String? imagePath;

  /// The year the stadium was built.
  final int yearBuilt;

  /// Creates a new [Stadium] instance with the provided field values.
  ///
  /// The [id] may be `null` for new stadiums that have not yet been
  /// inserted into the database. The [imagePath] is optional and may
  /// be used for UI display purposes.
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
  /// This map format is used when inserting or updating stadium records
  /// in the SQLite database.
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

  /// Creates a [Stadium] instance from a `Map<String, dynamic>` retrieved
  /// from the database.
  ///
  /// This factory constructor is used when reading stadium records from
  /// SQLite query results.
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
