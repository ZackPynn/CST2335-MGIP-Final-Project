import 'package:flutter/material.dart';
import 'package:final_temp/core/database/database.dart';
import 'package:final_temp/features/players/db/player_dao.dart';
import 'package:final_temp/features/players/controllers/player_controller.dart';
import 'package:final_temp/features/players/screens/player_home.dart';
import 'package:final_temp/features/games/db/game_dao.dart';
import 'package:final_temp/features/games/controllers/game_controller.dart';
import 'package:final_temp/features/games/screens/game_home.dart';

class DashBoard extends StatelessWidget {
  const DashBoard({super.key});

  Future<Widget> _buildPlayersHome() async {
    final db = await AppDatabase.getDatabase();
    final dao = PlayerDao(db);
    final controller = PlayerController(dao);
    return PlayersHome(controller: controller);
  }

  /// Builds the Games landing page: opens the shared database, ensures the
  /// games table exists, then wires the DAO and controller into [GamesHome].
  Future<Widget> _buildGamesHome() async {
    final db = await AppDatabase.getDatabase();
    final dao = GameDao(db);
    await dao.ensureTable();
    final controller = GameController(dao);
    return GamesHome(controller: controller);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      appBar: AppBar(
        title: const Text('Soccer App Dashboard'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.extent(
          maxCrossAxisExtent: 180,
          crossAxisSpacing: 16.0,
          mainAxisSpacing: 16.0,
          children: [
            _buildDashboardCard(
              context,
              "Players",
              Icons.person,
              Colors.deepOrange,
                  () async {
                final screen = await _buildPlayersHome();
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => screen),
                );
              },
            ),
            _buildDashboardCard(
              context,
              "Teams",
              Icons.group,
              Colors.green,
                  () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PlaceholderScreen(title: "Teams"),
                  ),
                );
              },
            ),
            _buildDashboardCard(
              context,
              "Games",
              Icons.sports_soccer,
              Colors.blue,
                  () async {
                final screen = await _buildGamesHome();
                if (!context.mounted) return;
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => screen),
                );
              },
            ),
            _buildDashboardCard(
              context,
              "Stadiums",
              Icons.location_city,
              Colors.purple,
                  () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PlaceholderScreen(title: "Stadiums"),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Reusable helper method to create dashboard buttons.
Widget _buildDashboardCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
    ) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(16.0),
    child: Card(
      elevation: 4.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: color),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ),
  );
}

/// Generic placeholder for other modules.
class PlaceholderScreen extends StatelessWidget {
  final String title;

  const PlaceholderScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("$title Placeholder")),
      body: Center(
        child: Text(
          "$title module will be wired here.",
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
