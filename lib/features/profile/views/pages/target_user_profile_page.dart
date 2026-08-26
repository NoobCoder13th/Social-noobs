import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:social_noobs/features/profile/controller/profile_controller.dart';
import 'package:social_noobs/features/profile/views/widgets/folow_btn.dart';
import 'package:social_noobs/features/profile/views/widgets/post_grid.dart';
import 'package:social_noobs/features/profile/views/widgets/profile_header.dart';

class TargetUserProfilePage extends ConsumerWidget {
  final String targetUid;

  const TargetUserProfilePage({super.key, required this.targetUid});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // SINGLE REQUEST WATCHER
    final profileAsync = ref.watch(profileDataProvider(targetUid));

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: profileAsync.when(
        data: (profile) => SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ProfileHeader(
                profile: profile,
                actionButton: FollowButton(targetUid: targetUid),
              ),
              const Divider(),
              // Posts pass directly from the profile object
              PostsGrid(posts: profile.posts, ref: ref),
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
      ),
    );
  }
}
