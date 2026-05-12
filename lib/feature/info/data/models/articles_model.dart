class Article {
  final String title;
  final String imageUrl;
  final String content;

  Article({
    required this.title,
    required this.imageUrl,
    required this.content,
  });

  factory Article.fromMap(Map<String, dynamic> map) {
    return Article(
      title: map['title'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      content: map['content'] ?? '',

    );
  }
}
