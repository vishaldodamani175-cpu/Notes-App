class Note {
  final String id;
  String title;
  String contentJson; // Stores the flutter_quill document as JSON string
  String? categoryId;
  DateTime createdAt;
  DateTime updatedAt;
  bool isSynced;

  Note({
    required this.id,
    required this.title,
    required this.contentJson,
    this.categoryId,
    required this.createdAt,
    required this.updatedAt,
    this.isSynced = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'contentJson': contentJson,
      'categoryId': categoryId,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isSynced': isSynced,
    };
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      title: map['title'],
      contentJson: map['contentJson'],
      categoryId: map['categoryId'],
      createdAt: DateTime.parse(map['createdAt']),
      updatedAt: DateTime.parse(map['updatedAt']),
      isSynced: map['isSynced'] ?? false,
    );
  }
}
