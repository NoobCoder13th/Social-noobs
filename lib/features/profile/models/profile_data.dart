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
}
