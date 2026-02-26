import 'package:code_without_ai/post/models/post.model.dart';
import 'package:code_without_ai/post/repositories/post.repository.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class PostState extends ChangeNotifier {
  //three states: loading, data loaded and error states
  bool _isLoading = false;
  List<PostModel> _posts = [];
  String? _error;

  bool get isLoading => _isLoading;
  List<PostModel> get posts => _posts;
  String? get error => _error;

  final PostRepository _postRepository;

  PostState(this._postRepository){
    getPosts();
  }
  
  Future<void> getPosts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _posts = await _postRepository.getPosts();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> createPost(PostModel postModel) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      await _postRepository.createPost(postModel);
      await getPosts();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updatePost(int id, PostModel postModel) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      await _postRepository.updatePost(id, postModel);
      await getPosts();
    } catch (e) {
      _error = e.toString();
    }finally{
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deletePost(int id) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try{
      await _postRepository.deletePost(id);
      await getPosts();
    }catch(e){
      _error = e.toString();
    }finally {
      _isLoading = false;
      notifyListeners();
    }
  }


}