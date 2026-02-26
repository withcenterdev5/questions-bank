class PostModel {
  int? id;
  final String title;
  final String content;
  final String author; 
  final DateTime date;
  PostModel(this.id, {required this.title, required this.content, required this.author, required this.date });
}