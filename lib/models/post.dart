class Post {
  final int? id;
  final String title;
  final String body;
  final String? imagePath;
  final String createdAt;

  const Post({
    this.id,
    required this.title,
    required this.body,
    this.imagePath,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'imagePath': imagePath,
      'createdAt': createdAt,
    };
  }

  factory Post.fromMap(Map<String, dynamic> map) {
    return Post(
      id: map['id'] as int?,
      title: map['title'] as String? ?? '',
      body: map['body'] as String? ?? '',
      imagePath: map['imagePath'] as String?,
      createdAt: map['createdAt'] as String? ?? '',
    );
  }

  Post copyWith({
    int? id,
    String? title,
    String? body,
    String? imagePath,
    String? createdAt,
    bool clearImage = false,
  }) {
    return Post(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      imagePath: clearImage ? null : (imagePath ?? this.imagePath),
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
