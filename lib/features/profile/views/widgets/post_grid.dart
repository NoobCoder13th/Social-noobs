import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:social_noobs/features/post/models/post_model.dart';
import 'package:social_noobs/features/post/views/widgets/post_card.dart';
import 'package:social_noobs/features/profile/controller/profile_controller.dart';
import 'package:social_noobs/features/profile/service/profile_service.dart';
import 'package:social_noobs/themes/theme.dart';

class PostsGrid extends StatelessWidget {
  final List<PostModel> posts;
  final WidgetRef ref;

  const PostsGrid({super.key, required this.posts, required this.ref});

  void deletePost(String id, BuildContext context) async {
    await ref.read(deletePostByIdProvider((pid: id, context: context)).future);
  }

  @override
  Widget build(BuildContext context) {
    if (posts.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 40),
          child: Text(
            'No posts yet',
            style: TextStyle(fontSize: 16, color: context.textMuted),
          ),
        ),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 4,
        mainAxisSpacing: 4,
        childAspectRatio: 1.0,
      ),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        final hasImage = post.imageUrl.trim().isNotEmpty;
        final userid = ref.watch(profileServiceProvider).currentUserId;
        if (userid == null) {
          return Text('');
        }

        final isCurrentUser = userid == post.uid;

        return GestureDetector(
          onTap: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: context.mainBg,
              builder: (context) => Padding(
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).padding.top + 16,
                  bottom: 16,
                  left: 16,
                  right: 16,
                ),
                child: SingleChildScrollView(
                  child: Stack(
                    children: [
                      PostCard(
                        name: post.name ?? '',
                        date: post.created_at ?? DateTime.now(),
                        text: post.text,
                        imageUrl: post.imageUrl,
                        avatar_url: post.avatar,
                        pid: post.id ?? '',
                        count: post.count!,
                        uid: post.uid,
                      ),
                      if (isCurrentUser)
                        Positioned(
                          child: IconButton(
                            onPressed: () => deletePost(post.id!, context),
                            icon: Icon(Icons.delete),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Container(
              decoration: BoxDecoration(
                color: context.mainBg,
                border: Border.all(color: context.border, width: 0.5),
                borderRadius: BorderRadius.circular(6),
              ),
              child: hasImage
                  ? Image.network(
                      post.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Center(
                        child: Icon(
                          Icons.broken_image,
                          color: context.textMuted,
                        ),
                      ),
                    )
                  : Center(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          post.text,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            color: context.textColor,
                          ),
                        ),
                      ),
                    ),
            ),
          ),
        );
      },
    );
  }
}
