import 'package:flutter/material.dart';
import 'package:code_without_ai/models/post/post.model.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Post> posts = [
    Post(
      title: 'post 1', 
      content: 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Blanditiis incidunt, voluptate dolores iusto labore aperiam?', 
      author: 'Ronnie Cutamora', 
      date: DateTime(2026, 2, 14)
    ),
    Post(
      title: 'post 1', 
      content: 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Blanditiis incidunt, voluptate dolores iusto labore aperiam?', 
      author: 'Ronnie Cutamora', 
      date: DateTime(2026, 2, 14)
    ),
    Post(
      title: 'post 1', 
      content: 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Blanditiis incidunt, voluptate dolores iusto labore aperiam?', 
      author: 'Ronnie Cutamora', 
      date: DateTime(2026, 2, 14)
    ),
    Post(
      title: 'post 1', 
      content: 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Blanditiis incidunt, voluptate dolores iusto labore aperiam?', 
      author: 'Ronnie Cutamora', 
      date: DateTime(2026, 2, 14)
    ),
    Post(
      title: 'post 1', 
      content: 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Blanditiis incidunt, voluptate dolores iusto labore aperiam?', 
      author: 'Ronnie Cutamora', 
      date: DateTime(2026, 2, 14)
    ),
    Post(
      title: 'post 1', 
      content: 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Blanditiis incidunt, voluptate dolores iusto labore aperiam?', 
      author: 'Ronnie Cutamora', 
      date: DateTime(2026, 2, 14)
    ),
    Post(
      title: 'post 1', 
      content: 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Blanditiis incidunt, voluptate dolores iusto labore aperiam?', 
      author: 'Ronnie Cutamora', 
      date: DateTime(2026, 2, 14)
    ),
    Post(
      title: 'post 1', 
      content: 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Blanditiis incidunt, voluptate dolores iusto labore aperiam?', 
      author: 'Ronnie Cutamora', 
      date: DateTime(2026, 2, 14)
    ),
    Post(
      title: 'post 1', 
      content: 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Blanditiis incidunt, voluptate dolores iusto labore aperiam?', 
      author: 'Ronnie Cutamora', 
      date: DateTime(2026, 2, 14)
    ),
    Post(
      title: 'post 1', 
      content: 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Blanditiis incidunt, voluptate dolores iusto labore aperiam?', 
      author: 'Ronnie Cutamora', 
      date: DateTime(2026, 2, 14)
    ),
    Post(
      title: 'post 1', 
      content: 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Blanditiis incidunt, voluptate dolores iusto labore aperiam?', 
      author: 'Ronnie Cutamora', 
      date: DateTime(2026, 2, 14)
    ),
    Post(
      title: 'post 1', 
      content: 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Blanditiis incidunt, voluptate dolores iusto labore aperiam?', 
      author: 'Ronnie Cutamora', 
      date: DateTime(2026, 2, 14)
    ),
    Post(
      title: 'post 1', 
      content: 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Blanditiis incidunt, voluptate dolores iusto labore aperiam?', 
      author: 'Ronnie Cutamora', 
      date: DateTime(2026, 2, 14)
    ),
    Post(
      title: 'post 1', 
      content: 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Blanditiis incidunt, voluptate dolores iusto labore aperiam?', 
      author: 'Ronnie Cutamora', 
      date: DateTime(2026, 2, 14)
    ),
    Post(
      title: 'post 1', 
      content: 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Blanditiis incidunt, voluptate dolores iusto labore aperiam?', 
      author: 'Ronnie Cutamora', 
      date: DateTime(2026, 2, 14)
    ),
    Post(
      title: 'post 1', 
      content: 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Blanditiis incidunt, voluptate dolores iusto labore aperiam?', 
      author: 'Ronnie Cutamora', 
      date: DateTime(2026, 2, 14)
    ),
    Post(
      title: 'post 1', 
      content: 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Blanditiis incidunt, voluptate dolores iusto labore aperiam?', 
      author: 'Ronnie Cutamora', 
      date: DateTime(2026, 2, 14)
    ),
    Post(
      title: 'post 1', 
      content: 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Blanditiis incidunt, voluptate dolores iusto labore aperiam?', 
      author: 'Ronnie Cutamora', 
      date: DateTime(2026, 2, 14)
    ),
    Post(
      title: 'post 1', 
      content: 'Lorem ipsum dolor sit amet, consectetur adipisicing elit. Blanditiis incidunt, voluptate dolores iusto labore aperiam?', 
      author: 'Ronnie Cutamora', 
      date: DateTime(2026, 2, 14)
    ),
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: const Text("Home"),
      ),
      body: ListView.builder(
        itemCount: posts.length,
        itemBuilder: (context, index) {
          final post = posts[index];
          return Card(
            color: Theme.of(context).colorScheme.primaryContainer,
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(post.title, style: Theme.of(context).textTheme.headlineLarge),
                  const SizedBox(height: 4),
                  Text(post.content, style: Theme.of(context).textTheme.bodyLarge,),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text(post.author, style: TextStyle(fontWeight: .bold),),
                      Text('${post.date.year}-${post.date.month}-${post.date.day}', style: TextStyle(fontWeight: .bold),),
                    ],
                  )
                ],
              ),
            ),
          );
        },
      )
    );
  }
}