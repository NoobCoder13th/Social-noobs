import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:social_noobs/features/auth/controllers/auth_controller.dart';
import 'package:social_noobs/features/profile/controller/profile_controller.dart';
import 'package:social_noobs/features/profile/service/profile_service.dart';
import 'package:social_noobs/features/profile/views/widgets/edit_profile_bottom_sheet.dart';
import 'package:social_noobs/features/profile/views/widgets/post_grid.dart';
import 'package:social_noobs/features/profile/views/widgets/profile_header.dart';
import 'package:social_noobs/themes/theme.dart';

class MyProfilePage extends ConsumerWidget {
  const MyProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUserId = ref.watch(profileServiceProvider).currentUserId;

    if (currentUserId == null) {
      return const Scaffold(
        body: Center(child: Text('User not authenticated')),
      );
    }

    final profileAsync = ref.watch(profileDataProvider(currentUserId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        actions: [
          IconButton(
            onPressed: () =>
                ref.read(authControllerProvider.notifier).signout(),
            icon: Icon(Icons.logout_outlined, color: context.textMuted),
          ),
          profileAsync.maybeWhen(
            data: (profile) => IconButton(
              icon: const Icon(Icons.edit_outlined),
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                  ),
                  builder: (context) => EditProfileBottomSheet(
                    currentName: profile.user.name,
                    currentAvatarUrl: profile.user.avatarUrl,
                    onSave: (name, newAvatarFile) {
                      ref
                          .read(profileControllerProvider.notifier)
                          .updateProfile(
                            uid: currentUserId,
                            name: name,
                            avatarFile: newAvatarFile,
                          );
                    },
                  ),
                );
              },
            ),
            orElse: () => const SizedBox.shrink(),
          ),
        ],
      ),
      body: profileAsync.when(
        data: (profile) => SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ProfileHeader(profile: profile),
              const Divider(),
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
