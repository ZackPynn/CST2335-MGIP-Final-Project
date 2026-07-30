import 'package:flutter/material.dart';
import '../models/player.dart';

/// A reusable list tile widget for displaying a soccer player in a ListView.
/// Used in PlayersHome to select a player and show details.
class PlayerListTile extends StatelessWidget {
  final Player player;
  final VoidCallback onTap;

  const PlayerListTile({
    super.key,
    required this.player,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        title: Text(
          '${player.firstName} ${player.lastName}',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text('Team ID: ${player.teamId}'),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
