import 'package:social_noobs/features/post/models/post_model.dart';

class PostState {
  final List<PostModel> posts;
  final bool isLoading;

  const PostState({this.posts = const [], this.isLoading = false});

  PostState copyWith({List<PostModel>? posts, bool? isLoading}) {
    return PostState(
      posts: posts ?? this.posts,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
