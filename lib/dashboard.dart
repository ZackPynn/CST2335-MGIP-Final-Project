import 'package:flutter/material.dart';
import 'package:final_temp/core/database/database.dart';

import 'package:final_temp/features/players/db/player_dao.dart';
import 'package:final_temp/features/players/controllers/player_controller.dart';
import 'package:final_temp/features/players/screens/player_home.dart';

import 'package:final_temp/features/stadiums/controllers/stadium_controller.dart';
import 'package:final_temp/features/stadiums/screens/stadium_home.dart';

import 'package:final_temp/features/games/controllers/game_controller.dart';
import 'package:final_temp/features/games/screens/game_home.dart';

import 'package:final_temp/features/teams/db/team_dao.dart';
import 'package:final_temp/features/teams/controllers/team_controller.dart';
import 'package:final_temp/features/teams/screens/team_home.dart';

/// The main dashboard screen for navigating between all major features.
///
/// This screen provides entry points to Players, Teams, Games, and Stadiums.
/// Each card loads the appropriate controller and navigates to the feature’s
/// home screen. Database initialization is performed lazily for features that
/// require their own DAOs.
class DashBoard extends StatelessWidget {
  /// Controller used for stadium operations.
  final StadiumController stadiumController;

  /// Controller used for game operations.
  final GameController gameController;

  const DashBoard({
    super.key,
    required this.stadiumController,
    required this.gameController,
  });

  /// Builds the Players feature home screen by initializing its DAO and controller.
  Future<Widget> _buildPlayersHome() async {
    final db = await AppDatabase.getDatabase();
    final dao = PlayerDao(db);
    final controller = PlayerController(dao);
    return PlayersHome(controller: controller);
  }

  /// Builds the Teams feature home screen by initializing its DAO and controller.
  Future<Widget> _buildTeamsHome() async {
    final db = await AppDatabase.getDatabase();
    final dao = TeamDao(db);
    final controller = TeamController(dao);
    return TeamsHome(controller: controller);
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
                  () async {
                final screen = await _buildTeamsHome();
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => screen),
                );
              },
            ),
            _buildDashboardCard(
              context,
              "Games",
              Icons.sports_soccer,
              Colors.blue,
                  () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => GamesHome(controller: gameController),
                  ),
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
                    builder: (_) => StadiumHome(controller: stadiumController),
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

/// Builds a styled dashboard card used for navigating to a feature.
///
/// Each card displays an icon and title, and triggers [onTap] when pressed.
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
