import 'dart:io';
import 'package:flutter/material.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'dashboard.dart';
import 'core/database/database.dart';
import 'core/localization/localization_service.dart';

import 'features/stadiums/controllers/stadium_controller.dart';
import 'features/stadiums/data/stadium_dao.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Desktop database initialization
  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }

  // Initialize database
  final db = await AppDatabase.getDatabase();
  final stadiumController = StadiumController(StadiumDao(db));

  // Initialize localization service
  final localization = LocalizationService();
  await localization.init();

  runApp(MyApp(
    stadiumController: stadiumController,
    localization: localization,
  ));
}

class MyApp extends StatelessWidget {
  final StadiumController stadiumController;
  final LocalizationService localization;

  const MyApp({
    super.key,
    required this.stadiumController,
    required this.localization,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: localization,
      builder: (_, __) {
        return MaterialApp(
          title: 'Soccer App Main (test)',
          debugShowCheckedModeBanner: false,
          home: DashBoard(stadiumController: stadiumController),
        );
      },
    );
  }
}
