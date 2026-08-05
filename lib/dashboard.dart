import 'package:flutter/material.dart';

import 'package:final_temp/core/database/database.dart';
import 'package:final_temp/features/players/db/player_dao.dart';
import 'package:final_temp/features/players/controllers/player_controller.dart';
import 'package:final_temp/features/players/screens/player_home.dart';

import 'package:final_temp/features/stadiums/controllers/stadium_controller.dart';
import 'package:final_temp/features/stadiums/screens/stadium_home.dart';

class DashBoard extends StatelessWidget {
  final StadiumController stadiumController;

  const DashBoard({super.key, required this.stadiumController});

  Future<PlayerController> _loadPlayerController() async {
    // Use the SAME database instance as stadiums
    final db = await AppDatabase.getDatabase();
    final dao = PlayerDao(db);
    return PlayerController(dao);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade500,
      appBar: AppBar(
        title: const Text('Soccer App Dashboard'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.black,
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
                final controller = await _loadPlayerController();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PlayersHome(controller: controller),
                  ),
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
                    builder: (_) =>
                    const PlaceholderScreen(title: "Teams"),
                  ),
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
                    builder: (_) =>
                    const PlaceholderScreen(title: "Games"),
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
                    builder: (_) =>
                        StadiumHome(controller: stadiumController),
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
