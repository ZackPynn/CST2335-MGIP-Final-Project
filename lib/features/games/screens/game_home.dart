import 'package:flutter/material.dart';
import '../controllers/game_controller.dart';
import '../lang_supp/game_localizations.dart';
import '../models/game.dart';
import '../widgets/game_list_tile.dart';
import 'game_crud.dart';
import 'game_details.dart';

/// The landing page of the Games feature and the target of the "Games" button
/// on the dashboard.
///
/// It shows a [ListView] of every stored game. On a narrow (phone) screen,
/// tapping a game opens the details on its own page; on a wide (tablet/desktop)
/// screen the details appear in a pane beside the list. The [AppBar] doubles as
/// the required ActionBar, with action items to switch language and to show
/// instructions.
class GamesHome extends StatefulWidget {
  /// The controller that loads and mutates games.
  final GameController controller;

  /// Creates the games landing page.
  const GamesHome({super.key, required this.controller});

  @override
  State<GamesHome> createState() => _GamesHomeState();
}

class _GamesHomeState extends State<GamesHome> {
  /// The width at or above which the side-by-side layout is used.
  static const double _tabletBreakpoint = 600;

  List<Game> _games = [];
  Game? _selected;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  /// Reloads the list from the database and keeps the current selection in sync
  /// (refreshed after an edit, cleared after a delete).
  Future<void> _reload() async {
    final list = await widget.controller.loadGames();
    if (!mounted) return;
    setState(() {
      _games = list;
      if (_selected != null) {
        final matches = list.where((g) => g.id == _selected!.id);
        _selected = matches.isEmpty ? null : matches.first;
      }
    });
  }

  /// Toggles between American and British English and confirms with a Snackbar.
  void _toggleLanguage() {
    final now = toggleGameLang();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(GameStrings(now).languageChanged)),
    );
  }

  /// Shows the ActionBar instructions dialog for the list screen.
  void _showInstructions(GameStrings s) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(s.instructions),
        content: Text(s.homeInstructions),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(MaterialLocalizations.of(context).okButtonLabel),
          ),
        ],
      ),
    );
  }

  /// Opens the add screen to create a new game.
  Future<void> _openAdd() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => GameAddEdit(
          controller: widget.controller,
          onSaved: _reload,
        ),
      ),
    );
  }

  /// Handles a tap on a list row for the current layout.
  void _onTapGame(Game game, bool isTablet) {
    setState(() => _selected = game);
    if (!isTablet) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => GameDetails(
            game: game,
            controller: widget.controller,
            onChanged: _reload,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<GameLang>(
      valueListenable: gameLangNotifier,
      builder: (context, lang, _) {
        final s = GameStrings(lang);
        return Scaffold(
          appBar: AppBar(
            title: Text(s.gamesTitle),
            backgroundColor: Colors.blueAccent,
            foregroundColor: Colors.white,
            actions: [
              IconButton(
                tooltip: 'English (US/UK)',
                icon: const Icon(Icons.translate),
                onPressed: _toggleLanguage,
              ),
              IconButton(
                tooltip: s.instructions,
                icon: const Icon(Icons.info_outline),
                onPressed: () => _showInstructions(s),
              ),
            ],
          ),
          body: LayoutBuilder(
            builder: (context, constraints) {
              final isTablet = constraints.maxWidth >= _tabletBreakpoint;
              final list = _buildList(s, isTablet);

              if (!isTablet) return list;

              return Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(flex: 2, child: list),
                  const VerticalDivider(width: 1),
                  Expanded(
                    flex: 3,
                    child: _selected == null
                        ? Center(
                            child: Text(
                              s.selectGame,
                              style: const TextStyle(
                                fontSize: 18,
                                color: Colors.grey,
                              ),
                            ),
                          )
                        : GameDetails(
                            game: _selected!,
                            controller: widget.controller,
                            onChanged: _reload,
                            embedded: true,
                          ),
                  ),
                ],
              );
            },
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: _openAdd,
            tooltip: s.addGame,
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }

  /// Builds the list (or an empty-state message when there are no games).
  Widget _buildList(GameStrings s, bool isTablet) {
    if (_games.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            s.noGames,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18, color: Colors.grey),
          ),
        ),
      );
    }
    return ListView.builder(
      itemCount: _games.length,
      itemBuilder: (_, i) {
        final game = _games[i];
        return GameListTile(
          game: game,
          strings: s,
          selected: isTablet && _selected?.id == game.id,
          onTap: () => _onTapGame(game, isTablet),
        );
      },
    );
  }
}
