class MindModel {
  int? id;
  String mind;
  String author;

  MindModel({this.id, required this.mind, required this.author});

  factory MindModel.fromJson(Map<String, dynamic> json) {
    return MindModel(
      id: json['id'],
      mind: json['mind'],
      author: json['author'],
    );
  }

  Map<String, dynamic> toJson() {
    return {"mind": mind, "author": author};
  }
}
