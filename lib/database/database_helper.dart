import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';


class DatabaseHelper {

  //private constructor
  DatabaseHelper._internal();
  //create singleton
  static final DatabaseHelper instance = DatabaseHelper._internal();

  //create static nullable database object
  static Database? _database;

  ///_database getter
  Future<Database> get database async {
    //check if there's an existing database object then return it immediately
    if(_database != null) return _database!;
    // if there's no existing database object, create it
    _database = await _initDatabase();
    return _database!;
  }


  ///database initializer
  Future<Database> _initDatabase() async {
    //get the database path of your app first
    final dbPath = await getDatabasesPath();
    //get your full database path with database file name
    final fullDbPath = join(dbPath, 'app.db');
    
    //open database
    return await openDatabase(fullDbPath, version: 1, onCreate: _createTables);
  }


  Future<void> _createTables(Database db, int version) async {
    await db.execute(
      "CREATE TABLE posts(id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT NOT NULL, content TEXT NOT NULL, author TEXT NOT NULL, date TEXT NOT NULL)"
    );
    await db.execute(
      "CREATE TABLE sessions(id INTEGER PRIMARY KEY AUTOINCREMENT, user TEXT NOT NULL, token TEXT NOT NULL)"
    );
  }


  // Future<void> _crud(Database db) async {
  //   //CRUD operations in SQLite
  //   //create
  //   await db.insert('posts', {
  //     'title': 'my first post',
  //     'content': 'post content',
  //     'auhor': 'Ronnie Cutmora',
  //     'date': DateTime(2026,2,25).toIso8601String()
  //   });
  //   //read
  //   final List<Map<String,dynamic>> rows = await db.query('posts');
  //   //converting rows into a list
  //   List<Post> posts = rows.map((row) => Post(title: row['title'], content: row['content'], author: row['author'], date: DateTime.parse(row['date'] as String))).toList();
  //   //update
  //   await db.update('posts', {
  //     'title': 'new post title',
  //     'content': 'new post content',
  //   }, where: 'id = ?', whereArgs: [1]);
  //   //delete
  //   await db.delete('posts', where: 'id = ?', whereArgs: [1]);
  // }

}


