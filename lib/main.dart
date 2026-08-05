import 'dart:io';
import 'package:flutter/material.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'dashboard.dart';
import 'core/database/database.dart';

import 'features/stadiums/controllers/stadium_controller.dart';
import 'features/stadiums/data/stadium_dao.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }


  final db = await AppDatabase.getDatabase();

  final stadiumController = StadiumController(StadiumDao(db));

  runApp(MyApp(stadiumController: stadiumController));
}

class MyApp extends StatelessWidget {
  final StadiumController stadiumController;

  const MyApp({super.key, required this.stadiumController});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Soccer App Main (test)',
      debugShowCheckedModeBanner: false,
      home: DashBoard(stadiumController: stadiumController),
    );
  }
}
