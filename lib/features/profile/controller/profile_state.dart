// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/foundation.dart';
import 'package:social_noobs/core/models/user_model.dart';

class ProfileState {
  final bool isUpdatingProfile;
  final bool isTogglingFollow;
  final bool isSearching;
  final Map<String, bool> optimisticFollowStatus;
  final List<UserModel> searchResults;
  final String? errorMessage;

  const ProfileState({
    this.isUpdatingProfile = false,
    this.isTogglingFollow = false,
    this.isSearching = false,
    this.optimisticFollowStatus = const {},
    this.searchResults = const [],
    this.errorMessage,
  });

  ProfileState copyWith({
    bool? isUpdatingProfile,
    bool? isTogglingFollow,
    bool? isSearching,
    Map<String, bool>? optimisticFollowStatus,
    List<UserModel>? searchResults,
    String? errorMessage,
  }) {
    return ProfileState(
      isUpdatingProfile: isUpdatingProfile ?? this.isUpdatingProfile,
      isTogglingFollow: isTogglingFollow ?? this.isTogglingFollow,
      isSearching: isSearching ?? this.isSearching,
      optimisticFollowStatus:
          optimisticFollowStatus ?? this.optimisticFollowStatus,
      searchResults: searchResults ?? this.searchResults,
      errorMessage: errorMessage,
    );
  }

  @override
  bool operator ==(covariant ProfileState other) {
    if (identical(this, other)) return true;

    return other.isUpdatingProfile == isUpdatingProfile &&
        other.isTogglingFollow == isTogglingFollow &&
        other.isSearching == isSearching &&
        mapEquals(other.optimisticFollowStatus, optimisticFollowStatus) &&
        listEquals(other.searchResults, searchResults) &&
        other.errorMessage == errorMessage;
  }

  @override
  int get hashCode {
    return isUpdatingProfile.hashCode ^
        isTogglingFollow.hashCode ^
        isSearching.hashCode ^
        optimisticFollowStatus.hashCode ^
        searchResults.hashCode ^
        errorMessage.hashCode;
  }
}
