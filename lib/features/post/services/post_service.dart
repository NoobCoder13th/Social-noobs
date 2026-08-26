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

  Stream<List<PostModel>> getPostsStream() {
    return _client
        .from('posts')
        .stream(primaryKey: ['id'])
        .order('created_at', ascending: false)
        .asyncMap((data) async {
          // If you need profiles/comments joined with real-time stream updates:
          final res = await _client
              .from('posts')
              .select('*, profiles(avatar_url, name), comments(count)')
              .order('created_at', ascending: false);

          return res
              .map(
                (e) => PostModel.fromMap(e).copyWith(
                  avatar: e['profiles']?['avatar_url'],
                  name: e['profiles']?['name'],
                  count: e['comments']?[0]?['count'] ?? 0,
                ),
              )
              .toList();
        });
  }
}
