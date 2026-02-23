import 'package:code_without_ai/models/post/post.model.dart';

class PostService {
  PostService();

  /// Simulates fetching a single post from an API.
  Future<Post> getPost() async {
    return await Future.delayed(const Duration(seconds: 3), () {
      return Post(
        title: 'My Post',
        content: 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Blanditiis incidunt, voluptate dolores iusto labore aperiam?',
        author: 'Ronnie Cutamora',
        date: DateTime(2026, 2, 23),
      );
    });
  }

  /// Simulates fetching a list of posts from an API.
  Future<List<Post>> getPosts() async {
    return await Future.delayed(const Duration(seconds: 3), () {
      return [
        Post(title: 'First Post',  content: 'Content of the first post.',  author: 'Ronnie',    date: DateTime(2026, 1, 1)),
        Post(title: 'Second Post', content: 'Content of the second post.', author: 'Cutamora',  date: DateTime(2026, 1, 15)),
        Post(title: 'Third Post',  content: 'Content of the third post.',  author: 'Ronnie',    date: DateTime(2026, 2, 1)),
        Post(title: 'Fourth Post', content: 'Content of the fourth post.', author: 'Cutamora',  date: DateTime(2026, 2, 14)),
        Post(title: 'Fifth Post',  content: 'Content of the fifth post.',  author: 'Ronnie',    date: DateTime(2026, 2, 23)),
      ];
    });
  }
}