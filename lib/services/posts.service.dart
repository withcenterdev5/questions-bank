import 'package:code_without_ai/models/post/post.model.dart';
class PostService {

  PostService();
  

  Future<List<Post>> getPosts() async{
    return await Future.delayed(Duration(seconds: 3), () {
      return [
        Post(
          title: 'My First Post', 
          content: "Lorem ipsum dolor sit amet, consectetur adipisicing elit. Blanditiis incidunt, voluptate dolores iusto labore aperiam?",
          author: "Ronnie Cutamora",
          date: DateTime(2026, 2, 24)
        ),
        Post(
          title: 'My Second Post', 
          content: "Lorem ipsum dolor sit amet, consectetur adipisicing elit. Blanditiis incidunt, voluptate dolores iusto labore aperiam?",
          author: "Ronnie Cutamora",
          date: DateTime(2026, 5, 24)
        ),
        Post(
          title: 'My Third Post', 
          content: "Lorem ipsum dolor sit amet, consectetur adipisicing elit. Blanditiis incidunt, voluptate dolores iusto labore aperiam?",
          author: "Ronnie Cutamora",
          date: DateTime(2026, 1, 24)
        ),
        Post(
          title: 'My Fourth Post', 
          content: "Lorem ipsum dolor sit amet, consectetur adipisicing elit. Blanditiis incidunt, voluptate dolores iusto labore aperiam?",
          author: "Ronnie Cutamora",
          date: DateTime(2026, 3, 24)
        ),
        Post(
          title: 'My Fifth Post', 
          content: "Lorem ipsum dolor sit amet, consectetur adipisicing elit. Blanditiis incidunt, voluptate dolores iusto labore aperiam?",
          author: "Ronnie Cutamora",
          date: DateTime(2026, 2, 24)
        ),
      ];
    });
  }


}