import 'package:expandable_text/expandable_text.dart';
import 'package:flutter/material.dart';
import 'package:social_noobs/core/utils/date_fromatter.dart';
import 'package:social_noobs/core/widgets/user_avatar.dart';
import 'package:social_noobs/features/comment/models/comment_model.dart';
import 'package:social_noobs/themes/theme.dart';

class CommentCard extends StatelessWidget {
  final CommentModel commentModel;
  const CommentCard({super.key, required this.commentModel});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        spacing: 5,
        children: [
          Container(
            padding: EdgeInsets.all(10),
            width: double.infinity,
            decoration: BoxDecoration(
              color: context.mainBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 10,
                      children: [
                        UserAvatar(
                          avatarUrl: commentModel.avatar_url,
                          size: 70,
                        ),

                        Text(
                          commentModel.name!,
                          style: TextStyle(
                            color: context.textColor,
                            fontSize: 20,
                          ),
                        ),
                      ],
                    ),

                    Text(DateFromatter().timeAgo(commentModel.created_at!)),
                  ],
                ),
                ExpandableText(
                  commentModel.message,
                  expandText: 'show more',
                  collapseText: 'show less',
                  maxLines: 1,
                  linkColor: context.textMuted,
                ),
              ],
            ),
          ),
          SizedBox(),
        ],
      ),
    );
  }
}
