import 'package:code_without_ai/providers/post/post.provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final postProvider = context.watch<PostProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
      ),
      body: _buildBody(context, postProvider)
      );
  }

  Widget _buildBody(BuildContext context, PostProvider postProvider){
    //posts loading
    if(postProvider.isLoading) return Center(child: const CircularProgressIndicator());

    //posts error
    if(postProvider.error != null) {
      return Center(
        child: Column(
          children: [
            Text("Error loading posts"),
            SizedBox(height: 8,),
            Text(postProvider.error!),
            SizedBox(height: 16,),
            FilledButton(onPressed: () => context.read<PostProvider>().fetchPosts(), child: Text("Retry"))
          ],
        ),
      );
    }

    //posts loaded 
    return RefreshIndicator(
      onRefresh: () => context.read<PostProvider>().fetchPosts(), 
      child: ListView.builder(
        itemCount: postProvider.posts.length,
        itemBuilder: (context, index) => Card(
          color: Theme.of(context).colorScheme.primaryContainer,
          margin: EdgeInsets.all(8.0),
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              children: [
                //post title
                Text(postProvider.posts[index].title, style: Theme.of(context).textTheme.titleSmall,),
                SizedBox(height: 10,),
                //post content
                Text(postProvider.posts[index].content),
                SizedBox(height: 15,),
                //post author and date
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Text(postProvider.posts[index].author, style: Theme.of(context).textTheme.labelLarge,),
                    Text(postProvider.posts[index].date.toString(), style: Theme.of(context).textTheme.labelLarge,)
                  ],
                )
              ],
            ),
          ),
        ),)
    );
  }
}

