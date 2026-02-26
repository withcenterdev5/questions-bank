import 'package:code_without_ai/models/post/post.model.dart';
import 'package:code_without_ai/services/post.service.dart';

class PostRepository {
  final PostService _service;
  PostRepository(this._service);

  Future<List<Post>> fetchPosts() async{
    return await _service.getPosts();
  }

  Future<void> uploadPost(Post post) async {
     return await _service.createPost(post);
  }
  Future<void> editPost(int id, Post post) async {
    return await _service.updatePost(id, post);
  }
  Future<int> removePost(int id) async {
    return await _service.deletePost(id);
  }
}