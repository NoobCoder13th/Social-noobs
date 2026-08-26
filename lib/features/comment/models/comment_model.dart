// ignore_for_file: public_member_api_docs, sort_constructors_first
class CommentModel {
  final String? id;
  final String pid;
  final String uid;
  final DateTime? created_at;
  final String? name;
  final String? avatar_url;
  final String message;
  CommentModel({
    this.id,
    required this.pid,
    required this.uid,
    this.created_at,
    this.name,
    this.avatar_url,
    required this.message,
  });

  CommentModel copyWith({
    String? id,
    String? pid,
    String? uid,
    DateTime? created_at,
    String? name,
    String? avatar_url,
    String? message,
  }) {
    return CommentModel(
      id: id ?? this.id,
      pid: pid ?? this.pid,
      uid: uid ?? this.uid,
      created_at: created_at ?? this.created_at,
      name: name ?? this.name,
      avatar_url: avatar_url ?? this.avatar_url,
      message: message ?? this.message,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'post_id': pid, 'uid': uid, 'message': message};
  }

  factory CommentModel.fromMap(Map<String, dynamic> map) {
    return CommentModel(
      id: map['id'] != null ? map['id'] as String : null,
      pid: map['post_id'] as String,
      uid: map['uid'] as String,
      created_at: DateTime.parse(map['created_at']),
      message: map['message'] as String,
    );
  }

  @override
  bool operator ==(covariant CommentModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.pid == pid &&
        other.uid == uid &&
        other.created_at == created_at &&
        other.name == name &&
        other.avatar_url == avatar_url &&
        other.message == message;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        pid.hashCode ^
        uid.hashCode ^
        created_at.hashCode ^
        name.hashCode ^
        avatar_url.hashCode ^
        message.hashCode;
  }
}
