import 'package:flutter/material.dart';
import '../../../core/localization/localization_service.dart';

import '../controllers/stadium_controller.dart';
import '../models/stadium.dart';
import 'stadium_CRUD.dart';

/// Displays detailed information about a single [Stadium].
///
/// This screen shows the stadium’s image (if available), name, location,
/// seating capacity, construction year, and identifier. It also provides
/// actions for editing, deleting, and switching languages.
class StadiumDetails extends StatelessWidget {
  /// The stadium whose details are displayed.
  final Stadium stadium;

  /// Controller used to perform edit and delete operations.
  final StadiumController controller;

  const StadiumDetails({
    super.key,
    required this.stadium,
    required this.controller,
  });

  /// Deletes the current stadium and returns to the previous screen.
  ///
  /// A snackbar is shown to confirm the deletion.
  Future<void> _deleteStadium(BuildContext context) async {
    await controller.deleteStadium(stadium.id!);

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(tr("snackbar_deleted"))),
      );
      Navigator.pop(context);
    }
  }

  /// Opens the stadium editor in edit mode.
  ///
  /// After returning from the editor, this screen closes to allow the
  /// parent list to refresh.
  Future<void> _editStadium(BuildContext context) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => StadiumCRUD(
          controller: controller,
          stadium: stadium,
        ),
      ),
    );

    if (context.mounted) {
      Navigator.pop(context);
    }
  }

  /// Builds the stadium image widget.
  ///
  /// If an image path is provided, the image is displayed inside a styled
  /// container. Otherwise, a placeholder icon is shown.
  Widget _buildImage() {
    if (stadium.imagePath != null && stadium.imagePath!.isNotEmpty) {
      return Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black, width: 3),
          borderRadius: BorderRadius.circular(12),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            stadium.imagePath!,
            width: double.infinity,
            height: 200,
            fit: BoxFit.cover,
          ),
        ),
      );
    }

    return const Icon(
      Icons.location_city,
      size: 120,
      color: Color(0xFFFF7F27),
    );
  }

  /// Toggles the active language between American and British English.
  void _toggleLanguage() {
    LocalizationService().toggleLanguage();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade900,
      appBar: AppBar(
        title: Text(
          stadium.name,
          style: const TextStyle(
            color: Color(0xFFFF7F27),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.black,
        foregroundColor: const Color(0xFFFF7F27),
        elevation: 2,
        actions: [
          IconButton(
            icon: const Icon(Icons.language, color: Color(0xFFFF7F27)),
            onPressed: _toggleLanguage,
          ),
          IconButton(
            icon: const Icon(Icons.edit, color: Color(0xFFFF7F27)),
            onPressed: () => _editStadium(context),
          ),
          IconButton(
            icon: const Icon(Icons.delete, color: Color(0xFFFF7F27)),
            onPressed: () => _deleteStadium(context),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Center(child: _buildImage()),
            const SizedBox(height: 24),
            Text(
              stadium.name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFFFF7F27),
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: Text(
                'id: ${stadium.id ?? "-"}',
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              "${tr("stadium_location")}: ${stadium.location}",
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                color: Color(0xFFFF7F27),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "${tr("stadium_capacity")}: ${stadium.capacity}",
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                color: Color(0xFFFF7F27),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "${tr("stadium_year_built")}: ${stadium.yearBuilt}",
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}