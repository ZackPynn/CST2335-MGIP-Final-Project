import 'package:flutter/material.dart';
import '../models/stadium.dart';

class StadiumListTile extends StatelessWidget {
  final Stadium stadium;
  final VoidCallback? onTap;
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
          '${stadium.location} • Capacity: ${stadium.capacity} • Built: ${stadium.yearBuilt}',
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
