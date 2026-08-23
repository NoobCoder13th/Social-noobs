import 'package:social_noobs/features/comment/models/comment_model.dart';

class CommentState {
  final List<CommentModel> comments;
  final bool isLoading;

  const CommentState({this.comments = const [], this.isLoading = false});

  CommentState copyWith({List<CommentModel>? comments, bool? isLoading}) {
    return CommentState(
      comments: comments ?? this.comments,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
