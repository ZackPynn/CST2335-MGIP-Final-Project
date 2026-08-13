import 'dart:io';
import 'package:flutter/material.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'dashboard.dart';
import 'core/database/database.dart';
import 'core/localization/localization_service.dart';

import 'features/stadiums/controllers/stadium_controller.dart';
import 'features/stadiums/data/stadium_dao.dart';

import 'features/games/controllers/game_controller.dart';
import 'features/games/db/game_dao.dart';

/// Application entry point.
///
/// Initializes platform‑specific database settings, loads the SQLite database,
/// prepares controllers for stadiums and games, initializes localization, and
/// launches the main Flutter application.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }

  final db = await AppDatabase.getDatabase();

  final stadiumController = StadiumController(StadiumDao(db));
  final gameController = GameController(GameDao(db));

  final localization = LocalizationService();
  await localization.init();

  runApp(
    MyApp(
      stadiumController: stadiumController,
      gameController: gameController,
      localization: localization,
    ),
  );
}

/// Root widget of the application.
///
/// Wraps the app in an [AnimatedBuilder] so that localization changes trigger
/// a rebuild. Provides the main dashboard as the home screen.
class MyApp extends StatelessWidget {
  /// Controller used for stadium operations.
  final StadiumController stadiumController;

  /// Controller used for game operations.
  final GameController gameController;

  /// Localization service used to manage language changes.
  final LocalizationService localization;

  const MyApp({
    super.key,
    required this.stadiumController,
    required this.gameController,
    required this.localization,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: localization,
      builder: (_, _) {
        return MaterialApp(
          title: 'Soccer App',
          debugShowCheckedModeBanner: false,
          home: DashBoard(
            stadiumController: stadiumController,
            gameController: gameController,
          ),
        );
      },
    );
  }
}
