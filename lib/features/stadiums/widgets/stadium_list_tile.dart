import 'package:flutter/material.dart';
import '../../../core/localization/localization_service.dart';
import '../models/stadium.dart';

/// A reusable list tile widget for displaying a single [Stadium] entry.
///
/// This widget is used in the stadium list on the StadiumHome screen.
/// It shows:
/// - A small stadium image (or placeholder icon)
/// - Stadium name
/// - Stadium location, capacity, and year built
///
/// It also supports:
/// - Tapping the tile to view/edit the stadium
/// - A delete icon for quick removal
///
/// The tile follows the same black/orange/grey theme used throughout
/// the Stadium feature.
class StadiumListTile extends StatelessWidget {
  /// The stadium displayed in this tile.
  final Stadium stadium;

  /// Callback triggered when the tile is tapped.
  ///
  /// Typically used to navigate to the StadiumCRUD view/edit screen.
  final VoidCallback? onTap;

  /// Callback triggered when the delete icon is pressed.
  ///
  /// Typically used to remove the stadium from the database.
  final VoidCallback? onDelete;

  const StadiumListTile({
    super.key,
    required this.stadium,
    this.onTap,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey.shade800,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Colors.black, width: 2),
      ),
      child: ListTile(
        leading: _buildImage(),
        title: Text(
          stadium.name,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFFFF7F27),
          ),
        ),
        subtitle: Text(
          '${stadium.location} • ${tr("stadium_capacity")}: ${stadium.capacity} • ${tr("stadium_year_built")}: ${stadium.yearBuilt}',
          style: const TextStyle(
            fontSize: 14,
            color: Colors.white,
          ),
        ),
        onTap: onTap,
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Color(0xFFFF7F27)),
          onPressed: onDelete,
        ),
      ),
    );
  }

  /// Builds the small stadium image shown on the left side of the tile.
  ///
  /// If an image path is provided, the image is displayed inside a
  /// bordered container. Otherwise, a placeholder icon is shown.
  Widget _buildImage() {
    if (stadium.imagePath != null && stadium.imagePath!.isNotEmpty) {
      return Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black, width: 2),
          borderRadius: BorderRadius.circular(8),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            stadium.imagePath!,
            fit: BoxFit.cover,
          ),
        ),
      );
    }

    return const Icon(
      Icons.location_city,
      size: 40,
      color: Color(0xFFFF7F27),
    );
  }
}
