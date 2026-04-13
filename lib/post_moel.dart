class PostModel {
  final int id;
  final String title;
  final String body;

  PostModel({
    required this.id,
    required this.title,
    required this.body,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? "",
      body: json['body'] ?? "",
    );
  }

  // // Normal Method
  //   static PostModel fromJson(Map<String, dynamic> json) {
  //   return PostModel(
  //     id: json['id'] ?? 0,
  //     title: json['title'] ?? "",
  //     body: json['body'] ?? "",
  //   );
  // }
}