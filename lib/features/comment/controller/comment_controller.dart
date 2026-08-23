import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:social_noobs/features/comment/controller/comment_state.dart';
import 'package:social_noobs/features/comment/models/comment_model.dart';
import 'package:social_noobs/features/comment/service/comment_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final commentControllerProvider =
    StateNotifierProvider<CommentController, CommentState>((ref) {
      final service = ref.watch(commentServiceProvider);
      return CommentController(service);
    });

class CommentController extends StateNotifier<CommentState> {
  final CommentService _service;
  RealtimeChannel? _commentSub;

  CommentController(this._service) : super(const CommentState());

  Future<void> uploadComment(CommentModel comment) async {
    if (comment.message.isEmpty) {
      return;
    }
    state = state.copyWith(isLoading: true);
    final res = await _service.uploadComment(comment);
    state = state.copyWith(isLoading: false);

    res.fold(
      (l) {
        debugPrint(l.message);
      },
      (r) {
        debugPrint(r);
      },
    );
  }

  Future<void> initComments(String pid) async {
    final res = await _service.fetchAllComments(pid);

    res.fold((l) {}, (comments) {
      state = state.copyWith(comments: comments);
    });
  }

  void commentSub(String pid) {
    debugPrint('📡 Starting post realtime subscription...');

    _commentSub = _service.commentSub(
      pid: pid,
      onChange: (payload) async {
        debugPrint('📡 CommentSub realtime event: ${payload.eventType}');

        if (payload.eventType == PostgresChangeEvent.insert) {
          if (payload.eventType == PostgresChangeEvent.insert) {
            final commentPostId = payload.newRecord['post_id'];

            if (commentPostId != pid) {
              return;
            }
            final commentId = payload.newRecord['id'];

            debugPrint('🆕 New comment detected: $commentId');
            debugPrint('📥 Fetching complete post data...');

            final res = await _service.getCommentById(commentId, pid);

            res.fold(
              (failure) => debugPrint(
                '❌ Failed to fetch realtime comment: ${failure.message}',
              ),
              (comment) {
                final exists = state.comments.any(
                  (item) => item.id == comment.id,
                );

                if (!exists) {
                  state = state.copyWith(
                    comments: [comment, ...state.comments],
                  );

                  debugPrint('✅ New comment added to state');
                }
              },
            );
          }
        }
      },
    );
  }

  void disposeSubscription() {
    debugPrint('📡 Disposing Comment realtime subscription...');

    _commentSub?.unsubscribe();
    _commentSub = null;

    debugPrint('✅ Comment realtime subscription disposed');
  }

  @override
  void dispose() {
    debugPrint('🗑️ Disposing Comment controller...');

    disposeSubscription();
    super.dispose();
  }
}
