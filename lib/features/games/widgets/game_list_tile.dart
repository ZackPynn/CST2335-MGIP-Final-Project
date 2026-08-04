import 'package:flutter/material.dart';
import '../lang_supp/game_localizations.dart';
import '../models/game.dart';

/// A reusable row that shows one [Game] inside the list on [GamesHome].
///
/// It displays the match-up (home team vs away team) as the title and the
/// localized date plus stadium as the subtitle. Tapping it calls [onTap], and
/// the currently [selected] tile is highlighted so the tablet/desktop
/// side-by-side layout shows which game is open.
class GameListTile extends StatelessWidget {
  /// The game to display.
  final Game game;

  /// The active language strings, used to localize the date and labels.
  final GameStrings strings;

  /// Whether this tile is the one currently shown in the details pane.
  final bool selected;

  /// Called when the user taps the tile.
  final VoidCallback onTap;

  /// Creates a tile for [game].
  const GameListTile({
    super.key,
    required this.game,
    required this.strings,
    required this.onTap,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      color: selected ? Colors.blue.shade50 : null,
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Colors.blueAccent,
          foregroundColor: Colors.white,
          child: Icon(Icons.sports_soccer),
        ),
        title: Text(
          'Team ${game.homeTeamId}  ${strings.vs}  Team ${game.awayTeamId}',
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          '${strings.formatDate(game.date)}  •  ${strings.stadiumId}: ${game.stadiumId}',
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
