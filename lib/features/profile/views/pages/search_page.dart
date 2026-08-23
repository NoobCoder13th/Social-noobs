import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:social_noobs/core/widgets/user_avatar.dart';
import 'package:social_noobs/features/profile/controller/profile_controller.dart';
import 'package:social_noobs/features/profile/views/pages/target_user_profile_page.dart';

class SearchPage extends ConsumerStatefulWidget {
  const SearchPage({super.key});

  @override
  ConsumerState<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends ConsumerState<SearchPage> {
  final controller = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final searchAsync = ref.watch(userSearchProvider(_searchQuery));

    return Column(
      children: [
        TextField(
          autofocus: true,
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'Search users...',
            prefixIcon: Icon(Icons.search),
          ),
          textInputAction: TextInputAction.search,
          onSubmitted: (value) {
            setState(() {
              _searchQuery = value;
            });
          },
        ),
        const SizedBox(height: 10),
        Expanded(
          child: _searchQuery.trim().isEmpty
              ? const Center(child: Text('Search for users'))
              : searchAsync.when(
                  data: (users) {
                    if (users.isEmpty) {
                      return const Center(child: Text('No users found'));
                    }

                    return ListView.builder(
                      itemCount: users.length,
                      itemBuilder: (context, index) {
                        final user = users[index];

                        return Column(
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => TargetUserProfilePage(
                                      targetUid: user.id!,
                                    ),
                                  ),
                                );
                              },
                              child: ListTile(
                                leading: UserAvatar(
                                  avatarUrl: user.avatarUrl,
                                  size: 50,
                                ),
                                title: Text(user.name),
                              ),
                            ),
                            Divider(
                              endIndent: MediaQuery.widthOf(context) / 4,
                              indent: 10,
                              height: 4,
                            ),
                            const SizedBox(height: 20),
                          ],
                        );
                      },
                    );
                  },
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (err, _) => Center(child: Text('Error: $err')),
                ),
        ),
      ],
    );
  }
}
