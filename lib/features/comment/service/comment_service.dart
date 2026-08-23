import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:social_noobs/core/failure.dart';
import 'package:social_noobs/core/providers/supabase_provider.dart';
import 'package:social_noobs/core/typedef.dart';
import 'package:social_noobs/features/comment/models/comment_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final commentServiceProvider = Provider(
  (ref) => CommentService(ref.watch(supaClientProvider)),
);

class CommentService {
  final SupabaseClient _client;
  CommentService(this._client);

  FET<String> uploadComment(CommentModel comment) async {
    try {
      await _client.from('comments').insert(comment.toMap());
      debugPrint('success uploading coment');
      return right('Succu upload');
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  FET<List<CommentModel>> fetchAllComments(String pid) async {
    try {
      final res = await _client
          .from('comments')
          .select('*, profiles(name, avatar_url)')
          .eq('post_id', pid)
          .order('created_at', ascending: false);
      final comments = res
          .map(
            (comment) => CommentModel.fromMap(comment).copyWith(
              name: comment['profiles']['name'],
              avatar_url: comment['profiles']?['avatar_url'],
            ),
          )
          .toList();
      debugPrint('fetch all comment success');
      return right(comments);
    } catch (e) {
      debugPrint('fetch all comment failed, ${e.toString()}');
      return left(Failure(e.toString()));
    }
  }

  FET<CommentModel> getCommentById(String cid, String pid) async {
    debugPrint('📥 Fetching comment with ID: $cid');

    try {
      final res = await _client
          .from('comments')
          .select('*, profiles(avatar_url, name)')
          .eq('id', cid)
          .eq('post_id', pid)
          .single();

      debugPrint('✅ Successfully fetched comment: $cid');

      return right(
        CommentModel.fromMap(res).copyWith(
          avatar_url: res['profiles']?['avatar_url'],
          name: res['profiles']['name'],
        ),
      );
    } catch (e) {
      debugPrint('❌ Failed to fetch post $cid: $e');

      return left(Failure(e.toString()));
    }
  }

  RealtimeChannel commentSub({
    required Future<void> Function(PostgresChangePayload payload) onChange,
    required String pid,
  }) {
    debugPrint('📡 Starting posts realtime subscription...');

    return _client
        .channel('comments-channel')
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'comments',
          callback: onChange,
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'post_id',
            value: pid,
          ),
        )
        .subscribe((status, error) {
          debugPrint('📡 Realtime status: $status');

          if (error != null) {
            debugPrint('❌ Realtime subscription error: $error');
          } else {
            debugPrint('✅ Posts realtime subscription active');
          }
        });
  }
}
