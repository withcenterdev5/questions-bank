import 'package:code_without_ai/models/post/post.model.dart';
import 'package:code_without_ai/services/posts.service.dart';

class PostRepository {
  final PostService _service;
  PostRepository(this._service);

  Future<List<Post>> fetchPosts() async{
    return await _service.getPosts();
  }
}