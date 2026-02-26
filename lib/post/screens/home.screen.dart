import 'package:code_without_ai/post/models/post.model.dart';
import 'package:code_without_ai/post/providers/post.state.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});




  @override
  Widget build(BuildContext context) {
    final postState = context.watch<PostState>();
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        centerTitle: false,
      ),
      body: _buildBody(context, postState),
      floatingActionButton: FloatingActionButton(onPressed: (){_showCreateDialog(context);}, child: Icon(Icons.add),)
    );
  }

  Widget _buildBody(BuildContext context, PostState postState) {
    //posts loading
    if(postState.isLoading) return const Center(child: CircularProgressIndicator(),);

    //posts error
    if(postState.error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text("Error loading posts..."),
            Text(postState.error!),
            SizedBox(height:  20),
            FilledButton(onPressed: () {context.read<PostState>().getPosts(); }, child: Text("Retry"))
          ],
        ),
      );
    }

  if(postState.posts.isEmpty) return const Center(child: Text("No posts yet. Tap \"+\" to create one."));

  //posts success
  return ListView.builder(
    itemCount: postState.posts.length,
    itemBuilder: (context, index) => Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: .spaceBetween,
              //post title and action buttons
              children: [
                Text(postState.posts[index].title, style: Theme.of(context).textTheme.titleMedium,),
                Row(
                  children: [
                    IconButton(onPressed: (){ _showEditDialog(context, postState.posts[index]); }, icon: Icon(Icons.edit)),
                    IconButton(onPressed: (){ _showDeleteDialog(context, postState.posts[index]); }, icon: Icon(Icons.delete, color: Colors.red,)),
                  ],
                )
              ],
            ),
            //post content
            Text(postState.posts[index].content, style: Theme.of(context).textTheme.bodyLarge,),
            SizedBox(height: 40),
            //post author and date
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(postState.posts[index].author, style: Theme.of(context).textTheme.labelMedium,),
                Text(postState.posts[index].date.toIso8601String())
              ],
            )
          ],
        ),
      ),
    ),
  );


  }
  
  void _showCreateDialog(BuildContext context) {

    final TextEditingController titleController = .new();
    final TextEditingController contentController = .new();
    final TextEditingController authorController = .new();


    void clearTextFields() {
      titleController.clear();
      contentController.clear();
      authorController.clear();
    }

    showDialog(context: context, builder: (context) => AlertDialog(
      title: Text("Create New Post", style: Theme.of(context).textTheme.labelLarge,),
      content: Column(
        mainAxisSize: .min,
        children: [
          TextField(
            controller: titleController,
            decoration: InputDecoration(label: Text('Title')),
          ),
          TextField(
            controller: contentController,
            decoration: InputDecoration(label: Text('Content')),
          ),
          TextField(
            controller: authorController,
            decoration: InputDecoration(label: Text('Your name')),
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: (){ Navigator.of(context).pop(); }, child: Text("cancel")),
        TextButton(onPressed: (){ 
          Navigator.of(context).pop();
          context.read<PostState>().createPost(PostModel(null, title: titleController.text, content: contentController.text, author: authorController.text, date: DateTime.now()));
          clearTextFields();
        }, child: Text("save"))
      ],
    ),);
  }
  
  
  
  void _showEditDialog(BuildContext context, PostModel post) {

    final TextEditingController titleController = .new(text: post.title);
    final TextEditingController contentController = .new(text: post.content);
    
    showDialog(context: context, builder: (context) => AlertDialog(
      title: Text("Edit Post: ${post.title}", style: Theme.of(context).textTheme.labelLarge,),
      content: Column(
        mainAxisSize: .min,
        children: [
          TextField(
            controller: titleController,
            decoration: InputDecoration(label: Text('Title')),
          ),
          TextField(
            controller: contentController,
            decoration: InputDecoration(label: Text('Content')),
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: (){ Navigator.of(context).pop(); }, child: Text("cancel")),
        TextButton(onPressed: (){ 
          Navigator.of(context).pop();
          context.read<PostState>().updatePost(post.id!, PostModel(post.id!, title: titleController.text, content: contentController.text, author: post.author, date: post.date));
        }, child: Text("save"))
      ],
    ),);
  }
  
  void _showDeleteDialog(BuildContext context, PostModel post) {
    showDialog(context: context, builder: (context) => AlertDialog(
      title: Text("Delete ${post.title}?", style: Theme.of(context).textTheme.labelLarge,),
      actions: [
        TextButton(onPressed: (){ Navigator.of(context).pop(); }, child: Text("cancel")),
        TextButton(onPressed: (){ 
          Navigator.of(context).pop();
          context.read<PostState>().deletePost(post.id!);
        }, child: Text("delete", style: TextStyle(color: Colors.red),))
      ],
    ),);
  }
  
}