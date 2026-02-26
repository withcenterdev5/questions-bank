import 'package:code_without_ai/models/post/post.model.dart';
import 'package:code_without_ai/repositories/post/post.repository.dart';
import 'package:flutter/material.dart';

class PostProvider extends ChangeNotifier {
  final PostRepository _repository;
  PostProvider(this._repository){
    fetchPosts();
  }
  // Posts states
  List<Post> _posts = [];
  String? _error;
  bool _isLoading = false;
  bool _isDeletingPost = false;

  //TODO: add another state called isUpdatingPost

  // getters so that UI can read those states and react accordingly
  List<Post> get posts => _posts;
  String? get error => _error;
  bool get isLoading => _isLoading;
  bool get isDeletingPost => _isDeletingPost;


  Future<void> uploadPost(Post post) async{
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      await _repository.uploadPost(post);
      await fetchPosts();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchPosts() async{
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _posts = await _repository.fetchPosts();      
    } catch (e) {
      _error = e.toString();
    }finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> editPost(int id, Post post) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      await _repository.editPost(id, post);
      await fetchPosts();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> removePost(int id) async {
    _isDeletingPost = true;
    _error = null;
    notifyListeners();
    try {
      _isDeletingPost = await _repository.removePost(id) > 0 ? true : false;
      await fetchPosts();

    } catch (e) {
      _error = e.toString();
    } finally{
      _isDeletingPost = false;
      notifyListeners();
    }
  }

}