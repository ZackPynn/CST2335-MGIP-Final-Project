import 'package:flutter/material.dart';
import '../models/player.dart';

/// A reusable list tile widget for displaying a single [Player] in a list.
///
/// Shows the player's full name, their team ID, and an arrow icon.
/// When tapped, triggers the [onTap] callback to open details or perform
/// another action depending on the parent screen.
class PlayerListTile extends StatelessWidget {
  /// The player whose information will be displayed in the tile.
  final Player player;

  /// Callback executed when the tile is tapped.
  final VoidCallback onTap;

  /// Creates a new [PlayerListTile] widget.
  const PlayerListTile({
    super.key,
    required this.player,
    required this.onTap,
  });

  /// Builds the visual representation of the player list tile.
  ///
  /// Includes:
  /// - A styled card container
  /// - Player name as the title
  /// - Team ID as the subtitle
  /// - A trailing arrow icon
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.black,
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: const BorderSide(color: Colors.orange, width: 1),
      ),
      child: ListTile(
        onTap: onTap,
        title: Text(
          '${player.firstName} ${player.lastName}',
          style: const TextStyle(
            color: Colors.orange,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        subtitle: Text(
          'Team ID: ${player.teamId}',
          style: TextStyle(
            color: Colors.grey[400],
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: Colors.orange,
          size: 18,
        ),
      ),
    );
  }
}
