import 'package:flutter/material.dart';
import 'package:social_noobs/core/const/icon_const.dart';
import 'package:social_noobs/core/utils/date_fromatter.dart';
import 'package:social_noobs/core/widgets/user_avatar.dart';
import 'package:social_noobs/features/comment/views/pages/comment_page.dart';
import 'package:social_noobs/themes/theme.dart';

class PostCard extends StatelessWidget {
  final String name;
  final String imageUrl;
  final DateTime date;
  final String? avatar_url;
  final String text;
  final String pid;
  final int count;
  final String uid;
  const PostCard({
    super.key,
    required this.name,
    this.imageUrl = '',
    required this.date,
    this.avatar_url,
    required this.text,
    required this.pid,
    required this.count,
    required this.uid,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: context.mainBg,
        border: Border.all(color: context.border, width: 0.7),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                spacing: 10,
                children: [
                  UserAvatar(avatarUrl: avatar_url, size: 70),
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),

          // Image
          if (imageUrl.isNotEmpty) ...[
            const SizedBox(height: 14),

            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                imageUrl,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ],

          // Post text
          const SizedBox(height: 14),

          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CommentPage(pid: pid)),
              );
            },
            child: Row(
              spacing: 5,
              children: [
                Image(
                  image: AssetImage(IconConst.commentIcon),
                  color: context.textMuted,
                  width: 20,
                ),
                Text(count.toString()),
              ],
            ),
          ),

          const SizedBox(height: 14),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(end: 20),
                  child: Text(
                    text,
                    style: const TextStyle(fontSize: 15, height: 1.4),
                  ),
                ),
              ),
              Text(
                DateFromatter().timeAgo(date),
                style: TextStyle(fontSize: 10),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
