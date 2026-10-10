class NotesModel {
  final int id;
  final String title;
  final String content;
  NotesModel({required this.id, required this.title, required this.content});

  factory NotesModel.fromjson(Map<String, dynamic> note) {
    return NotesModel(
      id: note['id'],
      title: note['title'],
      content: note['content'],
    );
  }
}
