import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

import '../../features/stadiums/data/stadium_table.dart';

/// Provides access to the application's SQLite database.
///
/// This class is responsible for creating and opening the database file,
/// initializing all required tables, and ensuring tables exist on both
/// new and existing installations.
///
/// The database stores data for players, stadiums, teams, and games.
/// All features in the application rely on this shared database.
class AppDatabase {
  /// Opens the database and ensures all required tables exist.
  ///
  /// Returns a fully initialized [Database] instance. If the database
  /// does not yet exist, it is created along with all required tables.
  /// If it already exists, missing tables are added during [onOpen].
  static Future<Database> getDatabase() async {
    final directory = await getApplicationDocumentsDirectory();
    final path = join(directory.path, 'soccer_app.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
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

        await db.execute(StadiumTable.createTable);

        await db.execute('''
          CREATE TABLE IF NOT EXISTS teams (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            city TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE IF NOT EXISTS games (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            date TEXT NOT NULL,
            stadiumId TEXT NOT NULL,
            homeTeamId TEXT NOT NULL,
            awayTeamId TEXT NOT NULL
          )
        ''');
      },
      onOpen: (db) async {
        await db.execute('''
          CREATE TABLE IF NOT EXISTS teams (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            city TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE IF NOT EXISTS games (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            date TEXT NOT NULL,
            stadiumId TEXT NOT NULL,
            homeTeamId TEXT NOT NULL,
            awayTeamId TEXT NOT NULL
          )
        ''');
      },
    );
  }
}
