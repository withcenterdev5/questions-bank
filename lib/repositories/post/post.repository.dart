import 'package:code_without_ai/models/post/post.model.dart';
import 'package:code_without_ai/services/post/post.service.dart';

class PostRepository {
  final PostService _service;
  PostRepository(this._service);

  /// Delegates single post fetching to [PostService].
  Future<Post> getPost() async {
    return await _service.getPost();
  }

  /// Delegates list fetching to [PostService].
  Future<List<Post>> getPosts() async {
    return await _service.getPosts();
  }
}