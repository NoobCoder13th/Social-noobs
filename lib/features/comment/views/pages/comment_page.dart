import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:social_noobs/features/comment/controller/comment_controller.dart';
import 'package:social_noobs/features/comment/views/widgets/comment_card.dart';
import 'package:social_noobs/features/comment/views/widgets/comment_field.dart';
import 'package:social_noobs/themes/theme.dart';

class CommentPage extends ConsumerWidget {
  final String pid;
  const CommentPage({super.key, required this.pid});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final commentsAsync = ref.watch(commentStream(pid));

    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              Expanded(
                child: commentsAsync.when(
                  data: (comments) {
                    if (comments.isEmpty) {
                      return Center(
                        child: Text(
                          'Be the first to interact',
                          style: TextStyle(color: context.textMuted),
                        ),
                      );
                    }
                    return ListView.builder(
                      itemCount: comments.length,
                      itemBuilder: (context, index) {
                        final comment = comments[index];
                        return CommentCard(
                          key: ValueKey(comment.id),
                          commentModel: comment,
                        );
                      },
                    );
                  },
                  error: (error, stack) =>
                      Center(child: Text(error.toString())),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                ),
              ),
              CommentField(pid: pid),
            ],
          ),
        ),
      ),
    );
  }
}
