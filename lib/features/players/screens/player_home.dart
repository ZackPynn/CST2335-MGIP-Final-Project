import 'package:flutter/material.dart';
import '../controllers/player_controller.dart';
import '../models/player.dart';
import 'player_CRUD.dart';
import 'player_details.dart';
import '../widgets/player_list_tile.dart';

/// The main landing page for the Player feature.
///
/// Displays a list of players retrieved from the database.
/// On tablets/desktops, player details appear beside the list.
/// On phones, details open in a separate screen.
///
/// This screen also provides:
/// - A button to add new players
/// - An instructions dialog
/// - Automatic reloading of the list after edits
class PlayersHome extends StatefulWidget {
  /// Controller used to load, insert, update, and delete players.
  final PlayerController controller;

  /// Creates a new [PlayersHome] screen.
  const PlayersHome({super.key, required this.controller});

  @override
  State<PlayersHome> createState() => _PlayersHomeState();
}

/// State class for [PlayersHome], managing list loading and UI behavior.
class _PlayersHomeState extends State<PlayersHome> {
  /// The list of players currently loaded from the database.
  List<Player> players = [];

  /// The player currently selected (tablet/desktop only).
  Player? selectedPlayer;

  @override
  void initState() {
    super.initState();
    _loadPlayers();
  }

  /// Loads all players from the database and updates the UI.
  ///
  /// Also ensures that if a player was previously selected, the selection
  /// remains valid after reloading.
  Future<void> _loadPlayers() async {
    final list = await widget.controller.loadPlayers();

    setState(() {
      players = list;
      print('DEBUG: loaded ${players.length} players');

      if (selectedPlayer != null) {
        final stillExists = players.any((p) => p.id == selectedPlayer!.id);

        if (!stillExists) {
          selectedPlayer = null;
          return;
        }

        selectedPlayer =
            players.firstWhere((p) => p.id == selectedPlayer!.id);
      }
    });
  }

  /// Opens the add/edit player screen.
  ///
  /// After saving, the list is reloaded.
  void _openAddPlayer(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PlayerAddEdit(
          controller: widget.controller,
          onSaved: _loadPlayers,
        ),
      ),
    );
  }

  /// Displays an instructions dialog explaining how to use the interface.
  void _openInstructions(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: const Text(
          'Instructions',
          style: TextStyle(color: Colors.orange),
        ),
        content: const Text(
          'Here you can manage players.\n\n'
              '- Add new players\n'
              '- Select a player to view details\n'
              '- Edit or delete players\n',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton(
            child: const Text('Close', style: TextStyle(color: Colors.orange)),
            onPressed: () => Navigator.pop(context),
          )
        ],
      ),
    );
  }

  /// Builds the main UI for the Player home screen.
  ///
  /// Layout behavior:
  /// - Tablet/Desktop: List on the left, details on the right.
  /// - Phone: List or empty-state message fills the screen.
  ///
  /// Includes a floating half-width "Add Player" button.
  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width >= 600;

    return Theme(
      data: Theme.of(context).copyWith(
        scaffoldBackgroundColor: Colors.grey[900],
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          foregroundColor: Colors.orange,
        ),
      ),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Players'),
          actions: [
            IconButton(
              icon: const Icon(Icons.info_outline, color: Colors.orange),
              onPressed: () => _openInstructions(context),
            ),
          ],
        ),

        body: Stack(
          children: [
            // Main content of page
            isTablet
                ? Row(
              children: [
                // Left side: player list
                Expanded(
                  flex: 2,
                  child: players.isEmpty
                      ? const SizedBox()
                      : ListView.builder(
                    itemCount: players.length,
                    itemBuilder: (_, i) {
                      final p = players[i];
                      return PlayerListTile(
                        player: p,
                        onTap: () {
                          setState(() {
                            selectedPlayer = p;
                          });
                        },
                      );
                    },
                  ),
                ),

                // Right side: details or empty state
                Expanded(
                  flex: 3,
                  child: players.isEmpty
                      ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(
                          Icons.person_add_alt_1,
                          color: Colors.orange,
                          size: 120,
                        ),
                        SizedBox(height: 20),
                        Text(
                          'Enter a player into the system',
                          style: TextStyle(
                            color: Colors.orange,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  )
                      : selectedPlayer == null
                      ? const Center(
                    child: Text(
                      'Select a player',
                      style: TextStyle(
                        color: Colors.orange,
                        fontSize: 20,
                      ),
                    ),
                  )
                      : PlayerDetails(
                    player: selectedPlayer!,
                    controller: widget.controller,
                    onUpdated: _loadPlayers,
                  ),
                ),
              ],
            )

            // Phone layout
                : players.isEmpty
                ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(
                    Icons.person_add_alt_1,
                    color: Colors.orange,
                    size: 120,
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Enter a player into the system',
                    style: TextStyle(
                      color: Colors.orange,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            )
                : ListView.builder(
              itemCount: players.length,
              itemBuilder: (_, i) {
                final p = players[i];
                return PlayerListTile(
                  player: p,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PlayerDetails(
                          player: p,
                          controller: widget.controller,
                          onUpdated: _loadPlayers,
                        ),
                      ),
                    );
                  },
                );
              },
            ),

            // Half-width floating button
            Positioned(
              bottom: 16,
              right: 16,
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.5,
                child: FloatingActionButton.extended(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.black,
                  onPressed: () => _openAddPlayer(context),
                  label: const Text(
                    'Add Player',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
