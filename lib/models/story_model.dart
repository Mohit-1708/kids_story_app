class StoryModel {
  final String title;
  final String content;

  StoryModel({
    required this.title,
    required this.content,
  });

  factory StoryModel.fromJson(Map<String, dynamic> json) {
    return StoryModel(
      title: json['title'],
      content: json['content'],
    );
  }
}