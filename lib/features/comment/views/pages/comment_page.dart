import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:social_noobs/features/comment/controller/comment_controller.dart';
import 'package:social_noobs/features/comment/views/widgets/comment_card.dart';
import 'package:social_noobs/features/comment/views/widgets/comment_field.dart';
import 'package:social_noobs/themes/theme.dart';

class CommentPage extends ConsumerStatefulWidget {
  final String pid;
  const CommentPage({super.key, required this.pid});

  @override
  ConsumerState<CommentPage> createState() => _CommentPageState();
}

class _CommentPageState extends ConsumerState<CommentPage> {
  @override
  void initState() {
    super.initState();
    ref.read(commentControllerProvider.notifier).initComments(widget.pid);
    ref.read(commentControllerProvider.notifier).commentSub(widget.pid);
  }

  @override
  Widget build(BuildContext context) {
    final comments = ref.watch(commentControllerProvider).comments;
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              Expanded(
                child: comments.isEmpty
                    ? Center(
                        child: Text(
                          'Be the first to interact',
                          style: TextStyle(color: context.textMuted),
                        ),
                      )
                    : ListView.builder(
                        itemCount: comments.length,
                        itemBuilder: (context, index) {
                          return CommentCard(commentModel: comments[index]);
                        },
                      ),
              ),

              CommentField(pid: widget.pid),
            ],
          ),
        ),
      ),
    );
  }
}
