import 'package:code_without_ai/models/post/post.model.dart';
import 'package:code_without_ai/database/database_helper.dart';
import 'package:sqflite/sqflite.dart';

class PostService {
  
  PostService();
  

  Future<List<Post>> getPosts() async{
    final db = await DatabaseHelper.instance.database;
    final rows = await db.query('posts');
    if(rows.isEmpty){
      await _seedPosts(db);
      final seededPosts = await db.query('posts');
      _parseRows(seededPosts);
    }
    return _parseRows(rows);
  }

  Future<void> _seedPosts(Database db) async {

    final List<Map<String, dynamic>> fakePosts = [
      {'title': 'first post title', 'content':'first post content', 'author': 'Ronnie Cutamora', 'date':DateTime(2026,2,28).toIso8601String()},
      {'title': 'second post title', 'content':'second post content', 'author': 'Ronnie Cutamora', 'date':DateTime(2026,2,26).toIso8601String()},
      {'title': 'third post title', 'content':'third post content', 'author': 'Ronnie Cutamora', 'date':DateTime(2026,2,27).toIso8601String()},
    ];

    for(final Map<String, dynamic> post in fakePosts){
      await db.insert('posts', post );
    }
  }

  List<Post> _parseRows(List<Map<String, dynamic>> rows){
    return rows.map((row) => Post(title: row['title'] as String, content: row['content'] as String, author: row['author'] as String, date: DateTime.parse(row['date'] as String))).toList();
  }

}