import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:social_noobs/core/providers/supabase_provider.dart';
import 'package:social_noobs/core/services/storage_upload.dart';
import 'package:social_noobs/core/utils/custom_snackbar.dart';
import 'package:social_noobs/features/post/controllers/post_state.dart';
import 'package:social_noobs/features/post/models/post_model.dart';
import 'package:social_noobs/features/post/services/post_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final postControllerProvider = StateNotifierProvider<PostController, PostState>(
  (ref) {
    return PostController(ref.watch(postServiceProvider), ref);
  },
);

class PostController extends StateNotifier<PostState> {
  final PostService _service;
  final Ref _ref;

  PostController(this._service, this._ref) : super(const PostState());

  RealtimeChannel? _postSubscription;

  Future<void> addPost(PostModel post, File? file, BuildContext context) async {
    debugPrint('📝 Starting add post...');
    state = state.copyWith(isLoading: true);

    var res;

    if (file != null) {
      debugPrint('🖼️ Image selected, preparing upload...');

      final uid = _ref.read(currentUserProvider);

      if (uid == null) {
        debugPrint('❌ Cannot add post: user ID is null');
        return;
      }

      debugPrint('⬆️ Uploading post image...');

      final imageUrl = await _ref
          .read(storageServiceProvider)
          .uploadToStorage(bucket: 'posts', uid: uid, file: file);

      if (imageUrl == null) {
        debugPrint('❌ Failed to upload post image');
        return;
      }

      debugPrint('✅ Post image uploaded successfully');

      post = post.copyWith(imageUrl: imageUrl);
    } else {
      debugPrint('ℹ️ No image selected for post');
    }

    debugPrint('📤 Sending post to service...');

    res = await _service.addPost(post);

    state = state.copyWith(isLoading: false);
    res.fold(
      (failure) {
        debugPrint('❌ Failed to add post: ${failure.message}');
        customSnackBar(context, '❌ Failed to add post');
      },
      (message) {
        debugPrint('✅ Post added successfully: $message');
        customSnackBar(context, '✅ Post added successfully');
      },
    );
    if (context.mounted) {
      Navigator.pop(context);
    }
  }

  // Initial fetch
  Future<void> initPosts() async {
    debugPrint('📥 Initializing posts...');

    final res = await _service.getPosts();

    res.fold(
      (failure) =>
          debugPrint('❌ Failed to initialize posts: ${failure.message}'),
      (posts) {
        state = state.copyWith(posts: posts);
        debugPrint('✅ Posts initialized: ${posts.length} posts loaded');
      },
    );
  }

  // Realtime subscription
  void postSub() {
    debugPrint('📡 Starting post realtime subscription...');

    _postSubscription = _service.postSub(
      onChange: (payload) async {
        debugPrint('📡 Post realtime event: ${payload.eventType}');

        if (payload.eventType == PostgresChangeEvent.insert) {
          final postId = payload.newRecord['id'];

          debugPrint('🆕 New post detected: $postId');
          debugPrint('📥 Fetching complete post data...');

          final res = await _service.getPostById(postId);

          res.fold(
            (failure) => debugPrint(
              '❌ Failed to fetch realtime post: ${failure.message}',
            ),
            (post) {
              final exists = state.posts.any((item) => item.id == post.id);

              if (!exists) {
                state = state.copyWith(posts: [post, ...state.posts]);

                debugPrint('✅ New post added to state');
              }
            },
          );
        }
      },
    );
  }

  void disposeSubscription() {
    debugPrint('📡 Disposing post realtime subscription...');

    _postSubscription?.unsubscribe();
    _postSubscription = null;

    debugPrint('✅ Post realtime subscription disposed');
  }

  @override
  void dispose() {
    debugPrint('🗑️ Disposing PostController...');

    disposeSubscription();
    super.dispose();
  }
}
