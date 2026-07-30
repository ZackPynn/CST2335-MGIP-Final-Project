import 'package:flutter/material.dart';
import '../controllers/player_controller.dart';
import '../models/player.dart';
import '../widgets/player_list_tile.dart';
import 'player_CRUD.dart';
import 'player_details.dart';

/// Landing page for the Players module.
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

      // Fix: Refresh selected player after update
      if (selectedPlayer != null) {
        final updated = players.firstWhere(
              (p) => p.id == selectedPlayer!.id,
          orElse: () => selectedPlayer!,
        );
        selectedPlayer = updated;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        scaffoldBackgroundColor: Colors.grey[900],
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          foregroundColor: Colors.orange,
        ),
        listTileTheme: const ListTileThemeData(
          iconColor: Colors.orange,
          textColor: Colors.orange,
        ),
      ),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Players'),
          actions: [
            IconButton(
              icon: const Icon(Icons.info_outline),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => const AlertDialog(
                    backgroundColor: Colors.black,
                    title: Text(
                      'Instructions',
                      style: TextStyle(color: Colors.orange),
                    ),
                    content: Text(
                      'Add, update, and delete soccer players.',
                      style: TextStyle(color: Colors.orange),
                    ),
                  ),
                );
              },
            )
          ],
        ),

        body: LayoutBuilder(
          builder: (context, constraints) {
            final isTablet = constraints.maxWidth > 600;

            return Row(
              children: [
                Expanded(
                  flex: 1,
                  child: players.isEmpty
                      ? _buildEmptyState()
                      : ListView.builder(
                    itemCount: players.length,
                    itemBuilder: (_, i) {
                      return PlayerListTile(
                        player: players[i],
                        onTap: () {
                          setState(() => selectedPlayer = players[i]);

                          if (!isTablet) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => PlayerDetails(
                                  player: players[i],
                                  controller: widget.controller,
                                  onUpdated: _loadPlayers,
                                ),
                              ),
                            );
                          }
                        },
                      );
                    },
                  ),
                ),

                if (isTablet)
                  Expanded(
                    flex: 1,
                    child: selectedPlayer == null
                        ? const SizedBox() // Fix: no duplicate empty state
                        : PlayerDetails(
                      player: selectedPlayer!,
                      controller: widget.controller,
                      onUpdated: _loadPlayers,
                    ),
                  ),
              ],
            );
          },
        ),

        floatingActionButton: FloatingActionButton.extended(
          onPressed: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => PlayerAddEdit(
                  controller: widget.controller,
                  onSaved: _loadPlayers,
                  // Fix: clear fields when adding a new player
                  existingPlayer: null,
                ),
              ),
            );
          },
          backgroundColor: Colors.orange,
          foregroundColor: Colors.black,
          icon: const Icon(Icons.add),
          label: const Text(
            "Add Player",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  /// Pumpkin-themed empty state when no players exist.
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.person_add_alt_1,
            size: 80,
            color: Colors.orange,
          ),
          const SizedBox(height: 20),
          const Text(
            "Enter a player into the system",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.orange,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "Use the Add Player button below.",
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
