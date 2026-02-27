import 'package:sqlite3/sqlite3.dart';
import 'package:path_provider/path_provider.dart';

class DBHelper {
  static Database? _db;

  // ── Init ──────────────────────────────────────────────
  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  static Future<Database> _initDB() async {
    //final path = join(Directory.systemTemp.path, 'app.db'); using the path package to get the database path
    final dir = await getApplicationDocumentsDirectory();
    final dbPath = '${dir.path}/app.db';
    final db = sqlite3.open(dbPath);

    db.execute('''
      CREATE TABLE IF NOT EXISTS questions (
        id    INTEGER PRIMARY KEY AUTOINCREMENT,
        name  TEXT NOT NULL,
        answer TEXT NOT NULL,
        timer INTEGER NOT NULL,
      )
    ''');

    return db;
  }

  // ── Create ────────────────────────────────────────────
  static  insertUser(String name, String email){
     await database.execute(
      'INSERT INTO users (name, email) VALUES (?, ?)',
      [name, email],
    );
  }

  // ── Read ──────────────────────────────────────────────
  static List<Row> getUsers() {
    return database.select('SELECT * FROM users');
  }

  // ── Update ────────────────────────────────────────────
  static void updateUser(int id, String name, String email) {
    database.execute(
      'UPDATE users SET name = ?, email = ? WHERE id = ?',
      [name, email, id],
    );
  }

  // ── Delete ────────────────────────────────────────────
  static void deleteUser(int id) {
    database.execute('DELETE FROM users WHERE id = ?', [id]);
  }

  // ── Close (call when done) ────────────────────────────
  static void close() {
    _db?.dispose();
    _db = null;
  }
}a