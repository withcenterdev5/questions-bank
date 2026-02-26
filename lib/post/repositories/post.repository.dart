
import 'package:code_without_ai/post/models/post.model.dart';
import 'package:code_without_ai/post/services/post.service.dart';

class PostRepository{
  final PostService _postService;
  PostRepository(this._postService);

  Future<void> createPost(PostModel postModel) async {
    await _postService.createPost(postModel);
  }

  Future<List<PostModel>> getPosts() async {
    final rows = await _postService.fetchPosts();
    return _parseRows(rows!);
  }
  Future<void> updatePost(int id, PostModel postModel) async {
    await _postService.updatePost(id, postModel);
  }

  Future<void> deletePost(int id) async {
    await _postService.deletePost(id);
  }



  List<PostModel> _parseRows(List<Map<String,dynamic>> rows ){
    return rows.map((row) => PostModel(row['id'], title: row['title'], content: row['content'], author: row['author'], date: DateTime.parse(row['date']))).toList();
  }


}