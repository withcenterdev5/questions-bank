import 'package:code_without_ai/models/post/post.model.dart';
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
      body: _buildBody(context, postProvider),
      floatingActionButton: FloatingActionButton(onPressed: () => _showCreateDialog(context), child: Icon(Icons.add),),
      );
  }
  //CREATE
  void _showCreateDialog(BuildContext context) {
    final TextEditingController titleController = .new();
    final TextEditingController contentController = .new();
    final TextEditingController authorController = .new();

    showDialog(context: context, builder: (context) => AlertDialog(
      title: Text("Create Post"),
      content: Column(
        mainAxisSize: .min,
        children: [
          TextField(controller: titleController, decoration: const InputDecoration(labelText: 'Title')),
          TextField(controller: contentController, decoration: const InputDecoration(labelText: 'Content')),
          TextField(controller: authorController, decoration: const InputDecoration(labelText: 'Author')), 
        ],
      ),
      // cancel and create buttons
      actions: [ 
        TextButton(onPressed: () { Navigator.pop(context); }, child: Text("cancel")), 
        FilledButton(onPressed: () {context.read<PostProvider>().uploadPost(Post(
          title: titleController.text, 
          content: contentController.text, 
          author: authorController.text, 
          date: DateTime.now())); Navigator.pop(context);
        }, child: Text("create"))
      ]
    ),);
  }
  //EDIT
  void _showEditDialog(BuildContext context, Post post){
    final TextEditingController titleController = .new(text: post.title);
    final TextEditingController contentController = .new(text: post.content);
    final TextEditingController authorController = .new(text: post.author);

  showDialog(context: context, builder: (context) => AlertDialog(
    title: Text("Edit Post: ${post.title}"),
    content: Column(
      mainAxisSize: .min,
      children: [
        TextField(controller: titleController, decoration: const InputDecoration(labelText: 'Title')),
        TextField(controller: contentController, decoration: const InputDecoration(labelText: 'Content')),
        TextField(controller: authorController, decoration: const InputDecoration(labelText: 'Author')), 
      ],
    ),
    //cancel and save buttons
    actions: [
       TextButton(onPressed: () { Navigator.pop(context); }, child: Text("cancel")), 
        FilledButton(onPressed: () { context.read<PostProvider>().editPost(post.id!,
          Post(title: titleController.text, content: contentController.text, author: authorController.text, date: post.date)
        ); Navigator.pop(context);
        }, child: Text("save"))
    ],
  ),);


  }


  Widget _buildBody(BuildContext context, PostProvider postProvider){
    // posts empty
    if(postProvider.posts.isEmpty) {
      return RefreshIndicator(
        onRefresh: () => context.read<PostProvider>().fetchPosts(),
        child: ListView(
          physics: AlwaysScrollableScrollPhysics(),
          children: [ const Center(
            child: Text("No posts yet. Please tap \"+\" to get started.")
          ),]
        ),
      );
    }
    //posts loading
    if(postProvider.isLoading) return const Center(child: CircularProgressIndicator());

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
          margin: const EdgeInsets.all(8.0),
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              mainAxisSize: .min,
              children: [
                //delete and update buttons
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    
                    Expanded(
                      child: Text(
                        postProvider.posts[index].title, 
                        style: Theme.of(context).textTheme.titleSmall,
                        overflow: TextOverflow.ellipsis,
                      )
                    ),
                    if(postProvider.isDeletingPost) const Padding(
                      padding:  EdgeInsets.all(8.0),
                      child: CircularProgressIndicator(),
                    ),

                    Row(
                      mainAxisSize: .min,
                      children: [
                        IconButton(
                          onPressed: (){ _showEditDialog(context, postProvider.posts[index]); }, 
                          icon: const Icon(Icons.edit)
                        ),
                         IconButton(
                          onPressed: () { context.read<PostProvider>().removePost(postProvider.posts[index].id!); }, 
                          icon: const Icon(Icons.delete, color: Colors.red,),
                        ),
                      ],
                    )
                  ],
                ),
                //post title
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
                ),
                

              ],
            ),
          ),
        ),)
    );
  }
}

