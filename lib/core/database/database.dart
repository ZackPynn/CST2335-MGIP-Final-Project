import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

import '../../features/stadiums/data/stadium_table.dart';

class AppDatabase {
  static Future<Database> getDatabase() async {
    final directory = await getApplicationDocumentsDirectory();
    final path = join(directory.path, 'soccer_app.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // Players table
        await db.execute('''
          CREATE TABLE players (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            firstName TEXT NOT NULL,
            lastName TEXT NOT NULL,
            address TEXT NOT NULL,
            dob TEXT NOT NULL,
            teamId TEXT NOT NULL
          )
        ''');

        // Stadiums table
        await db.execute(StadiumTable.createTable);
      },
    );
  }
}
