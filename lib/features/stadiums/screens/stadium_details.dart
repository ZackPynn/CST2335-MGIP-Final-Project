import 'package:flutter/material.dart';
import '../../../core/localization/localization_service.dart';

import '../controllers/stadium_controller.dart';
import '../models/stadium.dart';
import 'stadium_CRUD.dart';

/// A screen that displays detailed information about a single [Stadium].
///
/// This page shows the stadium’s image (if available), name, location,
/// and capacity. From here, the user can:
/// - Edit the stadium (opens the StadiumCRUD screen)
/// - Delete the stadium
///
/// The screen uses the same black/orange/grey theme as the rest of the
/// Stadium feature for visual consistency.
class StadiumDetails extends StatelessWidget {
  /// The stadium whose details are being displayed.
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
  /// This method calls the controller’s delete function and then pops
  /// the navigation stack if the context is still mounted.
  Future<void> _deleteStadium(BuildContext context) async {
    await controller.deleteStadium(stadium.id!);

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(tr("snackbar_deleted"))),
      );
      Navigator.pop(context);
    }
  }

  /// Opens the StadiumCRUD screen in Edit Mode for modifying this stadium.
  ///
  /// After the edit screen is closed, this page automatically pops
  /// to refresh the list on the previous screen.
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
  /// If an image path is provided, the image is displayed inside a
  /// bordered container. Otherwise, a placeholder icon is shown.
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

  /// Toggles between American and British English.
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
          ],
        ),
      ),
    );
  }
}
