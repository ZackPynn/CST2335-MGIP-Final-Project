import 'package:flutter/material.dart';
import '../controllers/player_controller.dart';
import '../models/player.dart';
import 'player_CRUD.dart';
import 'player_details.dart';
import '../widgets/player_list_tile.dart';

class PlayersHome extends StatefulWidget {
  final PlayerController controller;

  const PlayersHome({super.key, required this.controller});

  @override
  State<PlayersHome> createState() => _PlayersHomeState();
}

class _PlayersHomeState extends State<PlayersHome> {
  List<Player> players = [];
  Player? selectedPlayer;

  @override
  void initState() {
    super.initState();
    _loadPlayers();
  }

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
            // MAIN CONTENT
            isTablet
                ? Row(
              children: [
                // LEFT SIDE — Player List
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

                // RIGHT SIDE — Empty State or Details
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

            // PHONE LAYOUT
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

            // FLOATING HALF-WIDTH BUTTON (NO OVERLAP)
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
