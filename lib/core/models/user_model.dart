class UserModel {
  final String? id;
  final String name;
  final String? avatarUrl;
  final String email;
  final DateTime? updateAt;
  final List<String> followers;
  final List<String> following;

  const UserModel({
    this.id,
    required this.name,
    this.avatarUrl,
    required this.email,
    this.updateAt,
    this.followers = const [],
    this.following = const [],
  });
  UserModel copyWith({
    String? id,
    String? name,
    String? avatarUrl,
    String? email,
    DateTime? updateAt,
    List<String>? followers,
    List<String>? following,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      email: email ?? this.email,
      updateAt: updateAt ?? this.updateAt,
      followers: followers ?? this.followers,
      following: following ?? this.following,
    );
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      name: map['name'] as String,
      avatarUrl: map['avatar_url'],
      email: map['email'],
      updateAt: DateTime.parse(map['updated_at']),
    );
  }
}
