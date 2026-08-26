import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:social_noobs/core/providers/supabase_provider.dart';
import 'package:social_noobs/core/services/storage_upload.dart';
import 'package:social_noobs/core/utils/custom_snackbar.dart';
import 'package:social_noobs/features/post/models/post_model.dart';
import 'package:social_noobs/features/post/services/post_service.dart';

// StreamProvider fetches posts automatically when watched
final postsStreamProvider = StreamProvider.autoDispose<List<PostModel>>((ref) {
  final service = ref.watch(postServiceProvider);
  return service.getPostsStream();
});

final postControllerProvider = StateNotifierProvider<PostController, bool>((
  ref,
) {
  return PostController(ref.watch(postServiceProvider), ref);
});

class PostController extends StateNotifier<bool> {
  final PostService _service;
  final Ref _ref;

  PostController(this._service, this._ref) : super(false);

  Future<void> addPost(PostModel post, File? file, BuildContext context) async {
    debugPrint('📝 Starting add post...');
    state = true;

    if (file != null) {
      debugPrint('🖼️ Image selected, preparing upload...');

      final uid = _ref.read(currentUserProvider);

      if (uid == null) {
        debugPrint('❌ Cannot add post: user ID is null');
        state = false;
        return;
      }

      debugPrint('⬆️ Uploading post image...');

      final imageUrl = await _ref
          .read(storageServiceProvider)
          .uploadToStorage(bucket: 'posts', uid: uid, file: file);

      if (imageUrl == null) {
        debugPrint('❌ Failed to upload post image');
        state = false;
        return;
      }

      debugPrint('✅ Post image uploaded successfully');
      post = post.copyWith(imageUrl: imageUrl);
    } else {
      debugPrint('ℹ️ No image selected for post');
    }

    debugPrint('📤 Sending post to service...');

    final res = await _service.addPost(post);
    state = false;

    res.fold(
      (failure) {
        debugPrint('❌ Failed to add post: ${failure.message}');
        if (context.mounted) {
          customSnackBar(context, '❌ Failed to add post');
        }
      },
      (message) {
        debugPrint('✅ Post added successfully: $message');
        if (context.mounted) {
          customSnackBar(context, '✅ Post added successfully');
          Navigator.pop(context);
        }
      },
    );
  }
}
