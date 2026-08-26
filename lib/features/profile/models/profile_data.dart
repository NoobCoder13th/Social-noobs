// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/foundation.dart';

import 'package:social_noobs/core/models/user_model.dart';
import 'package:social_noobs/features/post/models/post_model.dart';

class ProfileDataModel {
  final UserModel user;
  final int postsCount;
  final int followersCount;
  final int followingCount;
  final bool isFollowing;
  final List<PostModel> posts;

  ProfileDataModel({
    required this.user,
    required this.postsCount,
    required this.followersCount,
    required this.followingCount,
    required this.isFollowing,
    required this.posts,
  });

  factory ProfileDataModel.fromMap(Map<String, dynamic> map) {
    return ProfileDataModel(
      user: UserModel.fromMap(map['user']),
      postsCount: map['posts_count'] ?? 0,
      followersCount: map['followers_count'] ?? 0,
      followingCount: map['following_count'] ?? 0,
      isFollowing: map['is_following'] ?? false,
      posts: (map['posts'] as List? ?? [])
          .map((p) => PostModel.fromMap(p as Map<String, dynamic>))
          .toList(),
    );
  }

  @override
  bool operator ==(covariant ProfileDataModel other) {
    if (identical(this, other)) return true;

    return other.user == user &&
        other.postsCount == postsCount &&
        other.followersCount == followersCount &&
        other.followingCount == followingCount &&
        other.isFollowing == isFollowing &&
        listEquals(other.posts, posts);
  }

  @override
  int get hashCode {
    return user.hashCode ^
        postsCount.hashCode ^
        followersCount.hashCode ^
        followingCount.hashCode ^
        isFollowing.hashCode ^
        posts.hashCode;
  }

  ProfileDataModel copyWith({
    UserModel? user,
    int? postsCount,
    int? followersCount,
    int? followingCount,
    bool? isFollowing,
    List<PostModel>? posts,
  }) {
    return ProfileDataModel(
      user: user ?? this.user,
      postsCount: postsCount ?? this.postsCount,
      followersCount: followersCount ?? this.followersCount,
      followingCount: followingCount ?? this.followingCount,
      isFollowing: isFollowing ?? this.isFollowing,
      posts: posts ?? this.posts,
    );
  }
}
