import 'package:flutter/material.dart';
import '../controllers/game_controller.dart';
import '../lang_supp/game_localizations.dart';
import '../models/game.dart';
import 'game_crud.dart';

/// Shows every detail of the selected [game] and offers Update and Delete.
///
/// The same widget is used in both responsive layouts: on a phone it is pushed
/// as its own screen (so it draws its own [AppBar]); on a tablet or desktop it
/// is [embedded] inside the list screen beside the [ListView], so the [AppBar]
/// is omitted. [onChanged] is called after an update or delete so the list (and
/// the tablet selection) can refresh.
class GameDetails extends StatelessWidget {
  /// The game whose details are shown.
  final Game game;

  /// The controller used for update/delete operations.
  final GameController controller;

  /// Called after the game is updated or deleted.
  final VoidCallback onChanged;

  /// Whether the widget is embedded in the side-by-side tablet layout.
  final bool embedded;

  /// Creates the details view.
  const GameDetails({
    super.key,
    required this.game,
    required this.controller,
    required this.onChanged,
    this.embedded = false,
  });

  /// Opens the add/edit screen pre-filled with this game so it can be updated.
  Future<void> _edit(BuildContext context) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => GameAddEdit(
          controller: controller,
          existingGame: game,
          onSaved: onChanged,
        ),
      ),
    );
  }

  /// Confirms with an [AlertDialog], then deletes the game and shows a Snackbar.
  Future<void> _confirmDelete(BuildContext context, GameStrings s) async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(s.deleteConfirmTitle),
        content: Text(s.deleteConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(s.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(s.delete, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    await controller.deleteGame(game.id!);
    onChanged();
    messenger.showSnackBar(SnackBar(content: Text(s.gameDeleted)));
    // On a phone this view is its own route, so close it. On a tablet it is
    // embedded and the parent clears the selection via onChanged instead.
    if (!embedded) navigator.pop();
  }

  /// Shows the ActionBar instructions dialog (phone layout only).
  void _showInstructions(BuildContext context, GameStrings s) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(s.instructions),
        content: Text(s.detailsInstructions),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(MaterialLocalizations.of(context).okButtonLabel),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<GameLang>(
      valueListenable: gameLangNotifier,
      builder: (context, lang, _) {
        final s = GameStrings(lang);
        final isPhone = MediaQuery.of(context).size.width < 600;

        final content = Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              Text(
                'Team ${game.homeTeamId}  ${s.vs}  Team ${game.awayTeamId}',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              _detailRow(Icons.calendar_today, s.dateHint, s.formatDate(game.date)),
              _detailRow(Icons.location_city, s.stadiumId, game.stadiumId),
              _detailRow(Icons.home, s.homeTeamId, game.homeTeamId),
              _detailRow(Icons.flight_takeoff, s.awayTeamId, game.awayTeamId),
              const SizedBox(height: 28),
              ElevatedButton.icon(
                onPressed: () => _edit(context),
                icon: const Icon(Icons.edit),
                label: Text(s.updateGame),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
              const SizedBox(height: 8),
              TextButton.icon(
                onPressed: () => _confirmDelete(context, s),
                icon: const Icon(Icons.delete, color: Colors.red),
                label: Text(
                  s.deleteGame,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
        );

        // Embedded in the tablet layout: no Scaffold/AppBar of its own.
        if (embedded || !isPhone) return content;

        // Phone layout: full screen with its own ActionBar.
        return Scaffold(
          appBar: AppBar(
            title: Text(s.gameDetails),
            backgroundColor: Colors.blueAccent,
            foregroundColor: Colors.white,
            actions: [
              IconButton(
                tooltip: s.instructions,
                icon: const Icon(Icons.info_outline),
                onPressed: () => _showInstructions(context, s),
              ),
            ],
          ),
          body: content,
        );
      },
    );
  }

  /// One labeled row of the details view, with a leading [icon].
  Widget _detailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Colors.blueAccent),
          const SizedBox(width: 12),
          Text(
            '$label: ',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Expanded(
            child: Text(value, style: const TextStyle(fontSize: 16)),
          ),
        ],
      ),
    );
  }
}
