import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:social_noobs/features/profile/controller/profile_controller.dart';
import 'package:social_noobs/themes/theme.dart';

class FollowButton extends ConsumerWidget {
  final String targetUid;

  const FollowButton({super.key, required this.targetUid});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(profileDataProvider(targetUid));
    final profileState = ref.watch(profileControllerProvider);

    // Fallback to server data if local optimistic override isn't set
    final serverIsFollowing = profileAsync.value?.isFollowing ?? false;
    final isFollowing =
        profileState.optimisticFollowStatus[targetUid] ?? serverIsFollowing;
    final isLoading = profileState.isTogglingFollow;

    final isUnfollowStyle = isFollowing;

    return ElevatedButton(
      onPressed: isLoading
          ? null
          : () {
              ref
                  .read(profileControllerProvider.notifier)
                  .toggleFollow(
                    targetUid: targetUid,
                    isCurrentlyFollowing: isFollowing,
                  );
            },
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: isUnfollowStyle ? context.mainBg : context.textColor,
        foregroundColor: isUnfollowStyle ? context.textColor : context.mainBg,
        disabledBackgroundColor: isUnfollowStyle
            ? context.mainBg
            : context.textColor.withOpacity(0.6),
        disabledForegroundColor: context.textMuted,
        side: isUnfollowStyle
            ? BorderSide(color: context.border)
            : BorderSide.none,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        minimumSize: const Size(0, 36),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 180),
        child: isLoading
            ? SizedBox(
                key: const ValueKey('loading'),
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: isUnfollowStyle ? context.textColor : context.mainBg,
                ),
              )
            : Row(
                key: ValueKey(isFollowing),
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    isFollowing ? Icons.check_rounded : Icons.person_add_alt_1,
                    size: 16,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    isFollowing ? 'Following' : 'Follow',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
