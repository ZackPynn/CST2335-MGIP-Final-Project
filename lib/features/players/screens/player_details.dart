import 'package:flutter/material.dart';
import '../controllers/player_controller.dart';
import '../models/player.dart';
import 'player_CRUD.dart';

/// Displays detailed information about a selected soccer player.
/// Used in both phone (full screen) and tablet/desktop (side-by-side) layouts.
class PlayerDetails extends StatelessWidget {
  final Player player;
  final PlayerController controller;
  final VoidCallback onUpdated;

  const PlayerDetails({
    super.key,
    required this.player,
    required this.controller,
    required this.onUpdated,
  });

  /// Shows a confirmation dialog before deleting the player.
  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Player'),
        content: const Text('Are you sure you want to delete this player?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              await controller.deletePlayer(player.id!);
              onUpdated();
              Navigator.pop(context); // close dialog
              Navigator.pop(context); // close details page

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

  /// Navigates to the Add/Edit screen to update the player.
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // On tablets, this Scaffold is ignored because it's embedded inside PlayersHome.
      appBar: MediaQuery.of(context).size.width < 600
          ? AppBar(
        title: const Text('Player Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => const AlertDialog(
                  title: Text('Instructions'),
                  content: Text(
                    'This page shows all details about the selected player.\n'
                        'You can update or delete the player using the buttons below.',
                  ),
                ),
              );
            },
          )
        ],
      )
          : null,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text(
              '${player.firstName} ${player.lastName}',
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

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
    );
  }

  /// Helper widget for displaying a labeled detail row.
  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label: ',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
