import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:social_noobs/core/models/user_model.dart';
import 'package:social_noobs/core/services/storage_upload.dart';
import 'package:social_noobs/features/profile/models/profile_data.dart';
import 'package:social_noobs/features/profile/service/profile_service.dart';

// Profile Update Controller
final profileControllerProvider = NotifierProvider<ProfileController, bool>(
  ProfileController.new,
);

class ProfileController extends Notifier<bool> {
  @override
  bool build() => false;

  Future<bool> updateProfile({
    required String uid,
    String? name,
    File? avatarFile,
  }) async {
    state = true;

    String? newAvatarUrl;

    if (avatarFile != null) {
      newAvatarUrl = await ref
          .read(storageServiceProvider)
          .uploadToStorage(
            bucket: 'profile_picture',
            uid: uid,
            file: avatarFile,
          );
    }

    final res = await ref
        .read(userServiceProvider)
        .updateUserProfile(uid: uid, name: name, avatarUrl: newAvatarUrl);

    return res.fold(
      (l) {
        state = false;
        return false;
      },
      (r) {
        ref.invalidate(profileDataProvider(uid));
        state = false;
        return true;
      },
    );
  }
}

// Search Provider
final userSearchProvider = FutureProvider.family<List<UserModel>, String>((
  ref,
  query,
) async {
  if (query.trim().isEmpty) return [];
  final service = ref.watch(userServiceProvider);
  final res = await service.searchUsersByQuery(query);

  return res.fold((failure) => throw failure.message, (users) => users);
});

// Single Unified Profile Provider (Includes User Info + Stats + Posts)
final profileDataProvider = FutureProvider.family<ProfileDataModel, String>((
  ref,
  targetUid,
) async {
  final service = ref.watch(userServiceProvider);
  final res = await service.fetchProfileData(targetUid);

  return res.fold((failure) => throw failure.message, (profile) => profile);
});

// Follow State & Controller
class FollowState {
  final bool isLoading;
  final String? errorMessage;

  const FollowState({this.isLoading = false, this.errorMessage});

  FollowState copyWith({bool? isLoading, String? errorMessage}) {
    return FollowState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

final followControllerProvider =
    StateNotifierProvider<FollowController, FollowState>((ref) {
      return FollowController(ref);
    });

class FollowController extends StateNotifier<FollowState> {
  final Ref _ref;

  FollowController(this._ref) : super(const FollowState());

  Future<bool> toggleFollow({
    required String targetUid,
    required bool isCurrentlyFollowing,
  }) async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    final service = _ref.read(userServiceProvider);
    final res = await service.toggleFollow(
      targetUid: targetUid,
      isCurrentlyFollowing: isCurrentlyFollowing,
    );

    return res.fold(
      (failure) {
        debugPrint(failure.message);
        state = state.copyWith(isLoading: false, errorMessage: failure.message);
        return false;
      },
      (newFollowStatus) {
        state = state.copyWith(isLoading: false);
        _ref.invalidate(profileDataProvider(targetUid));
        return true;
      },
    );
  }
}
