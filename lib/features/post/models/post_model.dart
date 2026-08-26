// ignore_for_file: public_member_api_docs, sort_constructors_first
class PostModel {
  final String? id;
  final String uid;
  final String text;
  final String imageUrl;
  final DateTime? created_at;
  final String? avatar;
  final String? name;
  final int? count;

  const PostModel({
    this.count,
    this.id,
    required this.uid,
    required this.text,
    required this.imageUrl,
    this.created_at,
    this.avatar,
    this.name,
  });

  PostModel copyWith({
    String? id,
    String? uid,
    String? text,
    String? imageUrl,
    String? avatar,
    String? name,
    int? count,
  }) {
    return PostModel(
      id: id ?? this.id,
      uid: uid ?? this.uid,
      text: text ?? this.text,
      imageUrl: imageUrl ?? this.imageUrl,
      created_at: created_at,
      avatar: avatar ?? this.avatar,
      name: name ?? this.name,
      count: count ?? this.count,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'uid': uid, 'text': text, 'image_url': imageUrl};
  }

  factory PostModel.fromMap(Map<String, dynamic> map) {
    return PostModel(
      id: map['id'] as String,
      uid: map['uid'] as String,
      text: map['text'] as String,
      imageUrl: map['image_url'] as String,
      created_at: DateTime.parse(map['created_at']),

      count: map['count'] ?? 0,
    );
  }

  @override
  bool operator ==(covariant PostModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.uid == uid &&
        other.text == text &&
        other.imageUrl == imageUrl &&
        other.created_at == created_at &&
        other.avatar == avatar &&
        other.name == name &&
        other.count == count;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        uid.hashCode ^
        text.hashCode ^
        imageUrl.hashCode ^
        created_at.hashCode ^
        avatar.hashCode ^
        name.hashCode ^
        count.hashCode;
  }
}
