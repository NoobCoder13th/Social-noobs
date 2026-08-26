import 'package:fpdart/fpdart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:social_noobs/features/profile/models/profile_data.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:social_noobs/core/failure.dart';
import 'package:social_noobs/core/models/user_model.dart';
import 'package:social_noobs/core/providers/supabase_provider.dart';
import 'package:social_noobs/core/typedef.dart';

final profileServiceProvider = Provider<ProfileService>(
  (ref) => ProfileService(ref.watch(supaClientProvider)),
);

class ProfileService {
  final SupabaseClient _client;
  ProfileService(this._client);

  String? get currentUserId => _client.auth.currentUser?.id;

  FET<List<UserModel>> searchUsersByQuery(String query) async {
    try {
      final res = await _client
          .from('profiles')
          .select()
          .ilike('name', '%$query%');
      return right(res.map((user) => UserModel.fromMap(user)).toList());
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  // SINGLE REQUEST: Fetches profile stats + user posts together
  FET<ProfileDataModel> fetchProfileData(String targetUid) async {
    try {
      final viewerUid = currentUserId;
      if (viewerUid == null) return left(Failure('User not authenticated'));

      final res = await _client.rpc(
        'get_user_profile_data',
        params: {'target_uid': targetUid, 'viewer_uid': viewerUid},
      );

      final Map<String, dynamic> data = Map<String, dynamic>.from(res as Map);
      return right(ProfileDataModel.fromMap(data));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  FET<bool> toggleFollow({
    required String targetUid,
    required bool isCurrentlyFollowing,
  }) async {
    try {
      final viewerUid = currentUserId;
      if (viewerUid == null) return left(Failure('User not authenticated'));

      if (isCurrentlyFollowing) {
        await _client.from('follows').delete().match({
          'follower_id': viewerUid,
          'following_id': targetUid,
        });
        return right(false);
      } else {
        await _client.from('follows').insert({
          'follower_id': viewerUid,
          'following_id': targetUid,
        });
        return right(true);
      }
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  FEV updateUserProfile({
    required String uid,
    String? name,
    String? avatarUrl,
  }) async {
    try {
      await _client
          .from('profiles')
          .update({
            if (name != null) 'name': name,
            if (avatarUrl != null) 'avatar_url': avatarUrl,
          })
          .eq('id', uid);

      return right(null);
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  FEV deletePostById(String pid) async {
    try {
      await _client.from('posts').delete().eq('id', pid);
      return right(null);
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }
}
