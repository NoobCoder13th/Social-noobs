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

    final followState = ref.watch(followControllerProvider);

    final isFollowing = profileAsync.value?.isFollowing ?? false;
    final isLoading = followState.isLoading;

    return ElevatedButton(
      onPressed: isLoading
          ? null
          : () {
              ref
                  .read(followControllerProvider.notifier)
                  .toggleFollow(
                    targetUid: targetUid,
                    isCurrentlyFollowing: isFollowing,
                  );
            },
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: context.mainBg,
        foregroundColor: context.textColor,
        disabledBackgroundColor: context.mainBg,
        disabledForegroundColor: context.textMuted,
        side: BorderSide(color: context.border),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        minimumSize: const Size(0, 40),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 180),
        child: isLoading
            ? SizedBox(
                key: const ValueKey('loading'),
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: context.textColor,
                ),
              )
            : Row(
                key: ValueKey(isFollowing),
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    isFollowing ? Icons.check_rounded : Icons.person_add_alt_1,
                    size: 18,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    isFollowing ? 'Unfollow' : 'Follow',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
      ),
    );
  }
}
