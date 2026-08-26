import 'package:flutter/foundation.dart';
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
      debugPrint('success uploading comment');
      return right('Succu upload');
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  /// Realtime stream that emits updated comments whenever changes happen in Supabase
  Stream<List<CommentModel>> getCommentsStream(String pid) {
    return _client
        .from('comments')
        .stream(primaryKey: ['id'])
        .eq('post_id', pid)
        .order('created_at', ascending: false)
        .asyncMap((_) async {
          // Join profiles table to get author name and avatar
          final res = await _client
              .from('comments')
              .select('*, profiles(name, avatar_url)')
              .eq('post_id', pid)
              .order('created_at', ascending: false);

          return res
              .map(
                (comment) => CommentModel.fromMap(comment).copyWith(
                  name: comment['profiles']?['name'] ?? '',
                  avatar_url: comment['profiles']?['avatar_url'],
                ),
              )
              .toList();
        });
  }
}
