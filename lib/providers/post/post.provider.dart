import 'package:code_without_ai/models/post/post.model.dart';
import 'package:code_without_ai/repositories/post/post.repository.dart';
import 'package:flutter/material.dart';

/// Manages the state of a single [Post] and a list of [Post] items.
///
/// This provider sits between the UI and the [PostRepository].
/// It tracks loading state and exposes any errors for both data shapes.
///
/// Usage:
/// ```dart
/// context.watch<PostProvider>().posts
/// context.read<PostProvider>().fetchPosts()
/// ```
class PostProvider extends ChangeNotifier {
  /// The repository this provider uses to fetch post data.
  final PostRepository _repository;

  // ---------------------------------------------------------------------------
  // Single post state
  // ---------------------------------------------------------------------------

  /// The fetched post. `null` if not yet loaded or if an error occurred.
  Post? _post;

  /// Whether a single-post fetch is currently in progress.
  bool _isLoading = false;

  /// The error message from the last failed single-post fetch.
  String? _error;

  // ---------------------------------------------------------------------------
  // Posts list state
  // ---------------------------------------------------------------------------

  /// The fetched list of posts. Empty until loaded.
  List<Post> _posts = [];

  /// Whether a list fetch is currently in progress.
  bool _isLoadingPosts = false;

  /// The error message from the last failed list fetch.
  String? _postsError;

  /// Creates a [PostProvider] and immediately fetches both data shapes.
  PostProvider(this._repository) {
    fetchPost();
    fetchPosts();
  }

  // ---------------------------------------------------------------------------
  // Getters
  // ---------------------------------------------------------------------------

  /// The current single post. `null` while loading or on error.
  Post? get post => _post;

  /// `true` while a single-post fetch is in progress.
  bool get isLoading => _isLoading;

  /// Error from the last failed single-post fetch. `null` if no error.
  String? get error => _error;

  /// The current list of posts. Empty while loading or on error.
  List<Post> get posts => _posts;

  /// `true` while a list fetch is in progress.
  bool get isLoadingPosts => _isLoadingPosts;

  /// Error from the last failed list fetch. `null` if no error.
  String? get postsError => _postsError;

  // ---------------------------------------------------------------------------
  // Methods
  // ---------------------------------------------------------------------------

  /// Fetches a single post from the repository.
  Future<void> fetchPost() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _post = await _repository.getPost();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Fetches the list of posts from the repository.
  ///
  /// Sets [isLoadingPosts] to `true` while the request is in flight,
  /// then stores the result in [posts] or an error message in [postsError].
  Future<void> fetchPosts() async {
    // 1. Enter loading state
    _isLoadingPosts = true;
    _postsError = null;
    notifyListeners();

    try {
      // 2. Ask the repository for the list
      _posts = await _repository.getPosts();
    } catch (e) {
      // 3. Something went wrong — store the message
      _postsError = e.toString();
    } finally {
      // 4. Always exit loading state, success or fail
      _isLoadingPosts = false;
      notifyListeners();
    }
  }
}