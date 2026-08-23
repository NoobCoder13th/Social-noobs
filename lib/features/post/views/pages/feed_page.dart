import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:social_noobs/features/post/controllers/post_controller.dart';
import 'package:social_noobs/features/post/views/pages/add_post_page.dart';
import 'package:social_noobs/features/post/views/widgets/post_card.dart';
import 'package:social_noobs/themes/theme.dart';

class FeedPage extends ConsumerStatefulWidget {
  const FeedPage({super.key});

  @override
  ConsumerState<FeedPage> createState() => _FeedPageState();
}

class _FeedPageState extends ConsumerState<FeedPage> {
  @override
  void initState() {
    super.initState();

    ref.read(postControllerProvider.notifier).initPosts();

    ref.read(postControllerProvider.notifier).postSub();
  }

  @override
  Widget build(BuildContext context) {
    final posts = ref.watch(postControllerProvider);

    return SafeArea(
      child: Scaffold(
        floatingActionButton: SizedBox(
          width: 48,
          height: 48,
          child: FloatingActionButton(
            backgroundColor: context.mainBg,
            elevation: 3,
            shape: const CircleBorder(),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AddPostPage()),
              );
            },
            child: const Icon(Icons.add, size: 22),
          ),
        ),
        body: ListView.builder(
          padding: EdgeInsets.all(10),
          itemCount: posts.posts.length,
          itemBuilder: (context, index) {
            final post = posts.posts[index];
            return PostCard(
              name: post.name!,
              date: post.created_at!,
              text: post.text,
              imageUrl: post.imageUrl,
              avatar_url: post.avatar,
              pid: post.id!,
              count: post.count ?? 0,
              uid: post.uid,
            );
          },
        ),
      ),
    );
  }
}
