import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:social_noobs/core/failure.dart';
import 'package:social_noobs/core/providers/supabase_provider.dart';
import 'package:social_noobs/core/typedef.dart';
import 'package:social_noobs/features/post/models/post_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final postServiceProvider = Provider((ref) {
  return PostService(ref.watch(supaClientProvider));
});

class PostService {
  final SupabaseClient _client;

  PostService(this._client);

  FET<String> addPost(PostModel post) async {
    debugPrint('📝 Adding post to database...');

    try {
      await _client.from('posts').insert(post.toMap());

      debugPrint('✅ Post added successfully');

      return right('post success');
    } catch (e) {
      debugPrint('❌ Failed to add post: $e');

      return left(Failure(e.toString()));
    }
  }

  FET<List<PostModel>> getPosts() async {
    debugPrint('📥 Fetching posts...');

    try {
      final res = await _client
          .from('posts')
          .select('*, profiles(avatar_url, name), comments(count)')
          .order('created_at', ascending: false);

      final posts = res
          .map(
            (e) => PostModel.fromMap(e).copyWith(
              avatar: e['profiles']['avatar_url'],
              name: e['profiles']['name'],
              count: e['comments'][0]['count'],
            ),
          )
          .toList();

      debugPrint('✅ Successfully fetched ${posts.length} posts');

      return right(posts);
    } catch (e) {
      debugPrint('❌ Failed to fetch posts: $e');

      return left(Failure(e.toString()));
    }
  }

  FET<PostModel> getPostById(String postId) async {
    debugPrint('📥 Fetching post with ID: $postId');

    try {
      final res = await _client
          .from('posts')
          .select('*, profiles(avatar_url, name), comments(count)')
          .eq('id', postId)
          .single();

      debugPrint('✅ Successfully fetched post: $postId');

      return right(
        PostModel.fromMap(res).copyWith(
          avatar: res['profiles']['avatar_url'],
          name: res['profiles']['name'],
          count: res['comments'][0]['count'],
        ),
      );
    } catch (e) {
      debugPrint('❌ Failed to fetch post $postId: $e');

      return left(Failure(e.toString()));
    }
  }

  RealtimeChannel postSub({
    required Future<void> Function(PostgresChangePayload payload) onChange,
  }) {
    debugPrint('📡 Starting posts realtime subscription...');

    return _client
        .channel('posts-channel')
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'posts',
          callback: onChange,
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
