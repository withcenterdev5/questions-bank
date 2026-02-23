import 'package:code_without_ai/providers/post/post.provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // context.watch rebuilds this widget whenever PostProvider calls
    // notifyListeners() — i.e. when loading starts/stops or data arrives.
    final provider = context.watch<PostProvider>();

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: const Text('Home'),
      ),
      body: _buildBody(context, provider),
    );
  }

  /// Decides what to render based on the provider's current list state.
  ///
  /// There are exactly 3 states to handle:
  /// - [PostProvider.isLoadingPosts] is true   → show a spinner
  /// - [PostProvider.postsError] is not null   → show error + retry
  /// - [PostProvider.posts] is not empty       → show the list
  Widget _buildBody(BuildContext context, PostProvider provider) {
    // State 1 — Loading
    if (provider.isLoadingPosts) {
      return _buildShimmerList(context);
    }

    // State 2 — Error
    if (provider.postsError != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Something went wrong',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              provider.postsError!,
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 16),
            FilledButton(
              // context.read inside a callback — we call a method, not watch
              onPressed: () => context.read<PostProvider>().fetchPosts(),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    // State 3 — Success
    return RefreshIndicator(
      // Pull to refresh calls fetchPosts() again
      onRefresh: () => context.read<PostProvider>().fetchPosts(),
      child: ListView.builder(
        itemCount: provider.posts.length,
        itemBuilder: (context, index) {
          final post = provider.posts[index];
          return Card(
            color: Theme.of(context).colorScheme.primaryContainer,
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    post.title,
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    post.content,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        post.author,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '${post.date.year}-${post.date.month}-${post.date.day}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
  /// Renders a shimmer-animated skeleton that mimics the shape of a real card.
  ///
  /// [Shimmer.fromColors] sweeps a highlight color across its child.
  /// The child is built from plain grey boxes that match the layout of
  Widget _buildShimmerList(BuildContext context) {
    return ListView.builder(
      // Fake a fixed number of skeleton cards while loading
      itemCount: 6,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey.shade300,      // the dull base
          highlightColor: Colors.grey.shade100, // the sweeping shine
          child: Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Mimics the title
                  Container(
                    width: double.infinity,
                    height: 20,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Mimics the first line of content
                  Container(
                    width: double.infinity,
                    height: 14,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Mimics the second line of content (shorter)
                  Container(
                    width: MediaQuery.of(context).size.width * 0.6,
                    height: 14,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Mimics the author + date row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 80,
                        height: 12,
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      Container(
                        width: 60,
                        height: 12,
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
