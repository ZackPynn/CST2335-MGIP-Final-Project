import 'package:flutter/material.dart';
import '../../../core/localization/localization_service.dart';
import '../models/stadium.dart';

/// A reusable list tile widget for displaying a single [Stadium].
///
/// The tile shows the stadium’s image (or a placeholder), name, location,
/// seating capacity, construction year, and identifier. It follows the
/// black/orange/grey theme used throughout the stadium feature and supports
/// tap and delete actions.
class StadiumListTile extends StatelessWidget {
  /// The stadium displayed in this tile.
  final Stadium stadium;

  /// Callback triggered when the tile is tapped.
  final VoidCallback? onTap;

  /// Callback triggered when the delete icon is pressed.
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
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              stadium.location,
              style: const TextStyle(fontSize: 14, color: Colors.white70),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 12,
              runSpacing: 4,
              children: [
                Text(
                  '${tr("stadium_capacity")}: ${stadium.capacity}',
                  style: const TextStyle(fontSize: 13, color: Colors.white60),
                ),
                Text(
                  '${tr("stadium_year_built")}: ${stadium.yearBuilt}',
                  style: const TextStyle(fontSize: 13, color: Colors.white60),
                ),
                Text(
                  'id: ${stadium.id ?? "-"}',
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.white60,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
        onTap: onTap,
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Color(0xFFFF7F27)),
          onPressed: onDelete,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
    );
  }

  /// Builds the stadium image shown on the left side of the tile.
  ///
  /// If an image path is provided, a small thumbnail is displayed. Otherwise,
  /// a placeholder icon is shown.
  Widget _buildImage() {
    if (stadium.imagePath != null && stadium.imagePath!.isNotEmpty) {
      return Container(
        width: 56,
        height: 56,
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
      size: 44,
      color: Color(0xFFFF7F27),
    );
  }
}
