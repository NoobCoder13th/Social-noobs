import 'package:flutter/material.dart';
import 'package:social_noobs/features/profile/models/profile_data.dart'; // Import your ProfileData model
import 'package:social_noobs/core/widgets/user_avatar.dart';
import 'package:social_noobs/themes/theme.dart';

class ProfileHeader extends StatelessWidget {
  final ProfileDataModel profile;
  final Widget? actionButton;

  const ProfileHeader({super.key, required this.profile, this.actionButton});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 20,
      children: [
        UserAvatar(avatarUrl: profile.user.avatarUrl, size: 100),
        Text(
          profile.user.name,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        if (actionButton != null) actionButton!,
        Container(
          decoration: BoxDecoration(
            color: context.mainBg,
            border: Border.all(color: context.border),
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 10),
          child: Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _StatRow(label: 'Posts', value: profile.postsCount),
              _StatRow(label: 'Following', value: profile.followingCount),
              _StatRow(label: 'Followers', value: profile.followersCount),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatRow extends StatelessWidget {
  final String label;
  final int value;

  const _StatRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: TextStyle(color: context.textMuted)),
        Text(value.toString()),
      ],
    );
  }
}
