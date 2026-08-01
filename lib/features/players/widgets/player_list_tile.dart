import 'package:flutter/material.dart';
import '../models/player.dart';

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
      color: Colors.black, // 🎃 Make tile black instead of white
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: const BorderSide(color: Colors.orange, width: 1), // 🎃 Orange border
      ),
      child: ListTile(
        onTap: onTap,
        title: Text(
          '${player.firstName} ${player.lastName}',
          style: const TextStyle(
            color: Colors.orange, // 🎃 Keep orange text
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        subtitle: Text(
          'Team ID: ${player.teamId}',
          style: TextStyle(
            color: Colors.grey[400], // 🎃 Soft grey subtitle
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: Colors.orange, // 🎃 Orange icon
          size: 18,
        ),
      ),
    );
  }
}
