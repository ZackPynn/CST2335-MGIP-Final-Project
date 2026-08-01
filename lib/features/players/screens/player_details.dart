import 'package:flutter/material.dart';
import '../controllers/player_controller.dart';
import '../models/player.dart';
import 'player_CRUD.dart';

/// Displays detailed information about a selected soccer player.
///
/// This widget is used in both phone layouts (full screen) and
/// tablet/desktop layouts (side-by-side with the list). It provides
/// options to update or delete the selected player.
class PlayerDetails extends StatelessWidget {
  /// The player whose details are being displayed.
  final Player player;

  /// Controller used to perform update and delete operations.
  final PlayerController controller;

  /// Callback triggered when the player is updated or deleted.
  final VoidCallback onUpdated;

  /// Creates a new [PlayerDetails] screen.
  const PlayerDetails({
    super.key,
    required this.player,
    required this.controller,
    required this.onUpdated,
  });

  /// Shows a confirmation dialog before deleting the selected player.
  ///
  /// If confirmed:
  /// - The player is deleted from the database.
  /// - The [onUpdated] callback is triggered.
  /// - The screen is closed appropriately depending on device width.
  /// - A Snackbar is shown to confirm deletion.
  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.black,
        title: const Text('Delete Player', style: TextStyle(color: Colors.orange)),
        content: const Text(
          'Are you sure you want to delete this player?',
          style: TextStyle(color: Colors.orange),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.orange)),
          ),
          TextButton(
            onPressed: () async {
              await controller.deletePlayer(player.id!);
              onUpdated();
              Navigator.pop(context);

              // On phones, also close the details page.
              if (MediaQuery.of(context).size.width < 600) {
                Navigator.pop(context);
              }

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Player deleted')),
              );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  /// Opens the player editing screen.
  ///
  /// Navigates to [PlayerAddEdit] with the current player's data pre-filled.
  /// After editing, the [onUpdated] callback is triggered.
  Future<void> _editPlayer(BuildContext context) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PlayerAddEdit(
          controller: controller,
          existingPlayer: player,
          onSaved: onUpdated,
        ),
      ),
    );
  }

  /// Builds the UI for displaying player details.
  ///
  /// Includes:
  /// - Player name
  /// - Address
  /// - Date of birth
  /// - Team ID
  /// - Update and Delete buttons
  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        scaffoldBackgroundColor: Colors.grey[900],
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.orange),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.black,
            padding: const EdgeInsets.symmetric(vertical: 14),
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: Colors.orange,
          ),
        ),
      ),
      child: Scaffold(
        appBar: MediaQuery.of(context).size.width < 600
            ? AppBar(
          backgroundColor: Colors.black,
          foregroundColor: Colors.orange,
          title: const Text('Player Details'),
        )
            : null,

        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: IntrinsicHeight(
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.orange, width: 2),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${player.firstName} ${player.lastName}',
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                  ),
                  const SizedBox(height: 20),

                  _detailRow('Address', player.address),
                  _detailRow('Date of Birth', player.dateOfBirth),
                  _detailRow('Team ID', player.teamId),

                  const SizedBox(height: 32),

                  ElevatedButton(
                    onPressed: () => _editPlayer(context),
                    child: const Text('Update Player'),
                  ),

                  const SizedBox(height: 8),

                  TextButton(
                    onPressed: () => _confirmDelete(context),
                    child: const Text(
                      'Delete Player',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Builds a labeled row for displaying a single player detail.
  ///
  /// Example:
  /// ```
  /// Address: 123 Main Street
  /// ```
  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label: ',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Colors.orange,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.orange,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
