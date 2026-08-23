import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:social_noobs/core/providers/supabase_provider.dart';
import 'package:social_noobs/core/utils/custom_loader.dart';
import 'package:social_noobs/features/comment/controller/comment_controller.dart';
import 'package:social_noobs/features/comment/models/comment_model.dart';
import 'package:social_noobs/themes/theme.dart';

class CommentField extends ConsumerStatefulWidget {
  final String pid;
  const CommentField({super.key, required this.pid});

  @override
  ConsumerState<CommentField> createState() => _CommentFieldState();
}

class _CommentFieldState extends ConsumerState<CommentField> {
  final _controller = TextEditingController();

  void uploadComment() async {
    final uid = ref.read(currentUserProvider);
    if (uid == null) {
      debugPrint('user is null');
    }
    final comment = CommentModel(
      pid: widget.pid,
      uid: uid!,
      message: _controller.text.trim(),
    );
    await ref.read(commentControllerProvider.notifier).uploadComment(comment);
    _controller.clear();
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isLoading = ref.watch(commentControllerProvider).isLoading;
    return TextField(
      controller: _controller,
      maxLines: 3,
      minLines: 1,
      decoration: InputDecoration(
        hintText: 'Write a comment...',
        hintStyle: TextStyle(color: context.textMuted, fontSize: 14),
        filled: true,
        fillColor: context.mainBg,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: context.border, width: 0.7),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: context.border, width: 0.7),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: context.border, width: 1.2),
        ),
        suffixIcon: IconButton(
          onPressed: uploadComment,
          icon: isLoading
              ? SizedBox(width: 20, height: 20, child: CustomLoader().loading())
              : Icon(Icons.send_rounded, size: 20),

          color: context.textMuted,
        ),
      ),
    );
  }
}
