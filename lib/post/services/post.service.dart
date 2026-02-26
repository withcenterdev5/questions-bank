import 'package:code_without_ai/database_helper.dart';
import 'package:code_without_ai/post/models/post.model.dart';
import 'package:flutter/widgets.dart';
import 'package:sqflite/sqflite.dart';

class PostService{
  
  PostService();

  Future<void> createPost(PostModel postModel) async {
    final db = await DatabaseHelper.instance.database;
    await db!.insert('posts', { 'title': postModel.title, 'content' : postModel.content, 'author' : postModel.author, 'date': postModel.date.toIso8601String()});
    debugPrint("Post Created");
  } 

  Future<List<Map<String, dynamic>>?> fetchPosts() async {
    return Future.delayed(Duration(milliseconds: 500),() async {
      final db = await DatabaseHelper.instance.database;
      final rows = await db?.query('posts');
      return rows;
    });
  }

  Future<void> updatePost(int id, PostModel postModel) async {
    final db = await DatabaseHelper.instance.database;
    await db!.update('posts', {'title': postModel.title, 'content': postModel.content, 'author': postModel.author, 'date': postModel.date.toIso8601String()}, where: 'id = ?', whereArgs: [id]);
    debugPrint("Post updated.");
  }

  Future<void> deletePost(int id) async{
    final db = await DatabaseHelper.instance.database;
    await db!.delete('posts', where: 'id = ?', whereArgs: [id]);
    debugPrint("Post deleted.");
  }

}