import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';



class DatabaseHelper {



  //database helper singleton
  static final DatabaseHelper instance = DatabaseHelper._internal();
  DatabaseHelper._internal();
  
  static Database? _database;

  Future<Database?> get database async {
    if(_database != null) return _database!;
    _database = await _initDatabase();
    debugPrint("Database created.");
    return _database!;

  }
  
  Future<Database> _initDatabase() async {
    //get the database path of this project
    final String dbPath = await getDatabasesPath();
    //get the full database path with the database file name
    final String fullDbPath = join(dbPath, 'app.db');
    //open the database
    return await openDatabase(fullDbPath, version: 1, onCreate: _createTables);
  }


  FutureOr<void> _createTables(Database db, int version) async {
    //create posts table
    await db.execute('CREATE TABLE posts(id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT NOT NULL, content TEXT NOT NULL, author TEXT NOT NULL, date TEXT NOT NULL)');
    //create sessions table for auth
    await db.execute('CREATE TABLE sessions(id INTEGER PRIMARY KEY AUTOINCREMENT, user TEXT NOT NULL, token TEXT NOT NULL)');
  }
}