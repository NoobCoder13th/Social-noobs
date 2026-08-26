import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:social_noobs/core/models/user_model.dart';
import 'package:social_noobs/core/services/storage_upload.dart';
import 'package:social_noobs/core/utils/custom_snackbar.dart';
import 'package:social_noobs/features/profile/controller/profile_state.dart';
import 'package:social_noobs/features/profile/models/profile_data.dart';
import 'package:social_noobs/features/profile/service/profile_service.dart';

final profileControllerProvider =
    StateNotifierProvider<ProfileController, ProfileState>((ref) {
      return ProfileController(
        profileService: ref.read(profileServiceProvider),
        ref: ref,
      );
    });

final profileDataProvider = FutureProvider.family<ProfileDataModel, String>((
  ref,
  targetUid,
) async {
  final res = await ref
      .watch(profileServiceProvider)
      .fetchProfileData(targetUid);

  return res.fold((failure) => throw failure.message, (profile) => profile);
});

final searchProvider = FutureProvider.family
    .autoDispose<List<UserModel>, String>((ref, query) async {
      if (query.trim().isEmpty) return [];
      final res = await ref
          .watch(profileServiceProvider)
          .searchUsersByQuery(query);

      return res.fold((failure) => throw failure.message, (users) => users);
    });

final deletePostByIdProvider =
    FutureProvider.family<void, ({String pid, BuildContext context})>((
      ref,
      args,
    ) async {
      final res = await ref
          .read(profileServiceProvider)
          .deletePostById(args.pid);
      return res.fold(
        (failure) => customSnackBar(args.context, failure.message),
        (success) =>
            customSnackBar(args.context, 'the post will be deleted soon'),
      );
    });

class ProfileController extends StateNotifier<ProfileState> {
  final Ref _ref;
  final ProfileService _profileService;

  ProfileController({required ProfileService profileService, required Ref ref})
    : _profileService = profileService,
      _ref = ref,
      super(const ProfileState());

  /// Update Profile Info
  Future<bool> updateProfile({
    required String uid,
    String? name,
    File? avatarFile,
  }) async {
    state = state.copyWith(isUpdatingProfile: true, errorMessage: null);

    String? newAvatarUrl;

    if (avatarFile != null) {
      newAvatarUrl = await _ref
          .read(storageServiceProvider)
          .uploadToStorage(
            bucket: 'profile_picture',
            uid: uid,
            file: avatarFile,
          );
    }

    final res = await _profileService.updateUserProfile(
      uid: uid,
      name: name,
      avatarUrl: newAvatarUrl,
    );

    state = state.copyWith(isUpdatingProfile: false);

    return res.fold(
      (failure) {
        state = state.copyWith(errorMessage: failure.message);
        return false;
      },
      (r) {
        _ref.invalidate(profileDataProvider(uid));
        return true;
      },
    );
  }

  /// Toggle Follow
  Future<bool> toggleFollow({
    required String targetUid,
    required bool isCurrentlyFollowing,
  }) async {
    final updatedMap = Map<String, bool>.from(state.optimisticFollowStatus);
    updatedMap[targetUid] = !isCurrentlyFollowing;
    state = state.copyWith(
      optimisticFollowStatus: updatedMap,
      isTogglingFollow: true,
    );

    final res = await _profileService.toggleFollow(
      targetUid: targetUid,
      isCurrentlyFollowing: isCurrentlyFollowing,
    );

    state = state.copyWith(isTogglingFollow: false);

    return res.fold(
      (failure) {
        final rollbackMap = Map<String, bool>.from(
          state.optimisticFollowStatus,
        );
        rollbackMap[targetUid] = isCurrentlyFollowing;
        state = state.copyWith(
          optimisticFollowStatus: rollbackMap,
          errorMessage: failure.message,
        );
        return false;
      },
      (newFollowStatus) {
        _ref.invalidate(profileDataProvider(targetUid));
        return true;
      },
    );
  }
}
