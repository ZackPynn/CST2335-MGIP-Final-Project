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
    setState(() => players = list);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Players'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => const AlertDialog(
                  title: Text('Instructions'),
                  content: Text('Add, update, and delete soccer players.'),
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
                child: ListView.builder(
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
                      ? const Center(child: Text('Select a player'))
                      : PlayerDetails(
                    player: selectedPlayer!,
                    controller: widget.controller,
                    onUpdated: _loadPlayers,
                  ),
                )
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => PlayerAddEdit(
                controller: widget.controller,
                onSaved: _loadPlayers,
              ),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
