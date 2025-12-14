class Post {
  String id;
  String content;
  String title;
  String writer;
  String imageurl;
  DateTime createdAt;

  Post({
    required this.id,
    required this.content,
    required this.title,
    required this.imageurl,
    required this.writer,
    required this.createdAt,
  });
  // 1. fromjson 네임드 생성자 만들기
  Post.fromjson(Map<String, dynamic> map)
    : this(
        content: map['content'],
        title: map['title'],
        writer: map['writer'],
        id: map['id'],
        imageurl: map['imageurl'],
        createdAt: DateTime.parse(map['createdAt']),
      );

  Map<String, dynamic> tojson() {
    return {
      'title': title,
      'content': content,
      'writer': writer,
      'imageurl': imageurl,
      'createdAt': createdAt.toIso8601String(),
      'id': id,
    };
  }
}
