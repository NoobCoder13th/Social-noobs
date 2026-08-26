// Controller definition
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:social_noobs/features/comment/models/comment_model.dart';
import 'package:social_noobs/features/comment/service/comment_service.dart';

final commentControllerProvider = StateNotifierProvider((ref) {
  final service = ref.watch(commentServiceProvider);
  return CommentController(service);
});

final commentStream = StreamProvider.family<List<CommentModel>, String>(
  (ref, pid) => ref.watch(commentServiceProvider).getCommentsStream(pid),
);

// Controller implementation
class CommentController extends StateNotifier<bool> {
  final CommentService _service;

  CommentController(this._service) : super(false); // Initial isLoading = false

  Future<void> uploadComment(CommentModel comment) async {
    if (comment.message.trim().isEmpty) return;

    state = true; // isLoading = true
    final res = await _service.uploadComment(comment);
    state = false; // isLoading = false

    res.fold(
      (l) => debugPrint('❌ Comment error: ${l.message}'),
      (r) => debugPrint('✅ Comment uploaded: $r'),
    );
  }
}
