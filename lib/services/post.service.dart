import 'package:code_without_ai/models/post/post.model.dart';
import 'package:code_without_ai/database/database_helper.dart';
import 'package:sqflite/sqflite.dart';

class PostService {
  
  PostService();
  
  //create
  Future<void> createPost(Post post) async {
    final db = await DatabaseHelper.instance.database;
    await db.insert('posts', {
      'title':post.title, 
      'content':post.content, 
      'author': post.author,
      'date': post.date.toIso8601String()
    });
  }
  //read
  Future<List<Post>> getPosts() async{
    return Future.delayed(Duration(seconds: 2), () async {
      final db = await DatabaseHelper.instance.database;
      final rows = await db.query('posts');
      if(rows.isEmpty){
        //await _seedPosts(db);
        //final seededPosts = await db.query('posts');
        //_parseRows(seededPosts);
        return [];
      }
      return _parseRows(rows);
    },);
  }

  //update 
  Future<void> updatePost(int id, Post post) async {
    final db = await DatabaseHelper.instance.database;
    await db.update('posts', {
      'title': post.title,
      'content': post.content,
      'author': post.author,
      'date': post.date.toIso8601String()
    },where: 'id = ?', whereArgs: [id] );
  }


  //delete
  Future<int> deletePost(int id) async {
    final db = await DatabaseHelper.instance.database;
    return await db.delete('posts', where: 'id = ?', whereArgs: [id]);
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
    return rows.map((row) => Post(id: row['id'], title: row['title'] as String, content: row['content'] as String, author: row['author'] as String, date: DateTime.parse(row['date'] as String))).toList();
  }

}