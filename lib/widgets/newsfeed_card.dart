import 'package:flutter/material.dart';

import '../constants.dart';
import 'custom_text.dart';

class NewsfeedCard extends StatelessWidget {
  final String name;
  final String date;
  final String post;
  final String? imageUrl;
  final String? profileImage;
  final int likes;
  final int comments;

  const NewsfeedCard({
    super.key,
    required this.name,
    required this.date,
    required this.post,
    this.imageUrl,
    this.profileImage,
    this.likes = 0,
    this.comments = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile information
            Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: AppColors.lightGrey,
                  backgroundImage: profileImage != null
                      ? NetworkImage(profileImage!)
                      : null,
                  child: profileImage == null ? const Icon(Icons.person) : null,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: name,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                      CustomText(
                        text: date,
                        color: AppColors.grey,
                        fontSize: 12,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz, color: AppColors.grey),
              ],
            ),

            const SizedBox(height: 12),

            // Post description
            CustomText(text: post, fontSize: 14),

            // Optional post image
            if (imageUrl != null && imageUrl!.isNotEmpty) ...[
              const SizedBox(height: 12),
              imageUrl!.startsWith('http')
                  ? Image.network(
                      imageUrl!,
                      width: double.infinity,
                      height: 200,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const SizedBox(
                          height: 100,
                          child: Center(child: Icon(Icons.broken_image)),
                        );
                      },
                    )
                  : Image.asset(
                      imageUrl!,
                      width: double.infinity,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
            ],

            const SizedBox(height: 12),

            // Likes and comments
            Row(
              children: [
                const Icon(
                  Icons.thumb_up,
                  color: AppColors.facebookBlue,
                  size: 17,
                ),
                const SizedBox(width: 5),
                CustomText(
                  text: likes.toString(),
                  color: AppColors.grey,
                  fontSize: 12,
                ),
                const Spacer(),
                CustomText(
                  text: '$comments comments',
                  color: AppColors.grey,
                  fontSize: 12,
                ),
              ],
            ),

            const Divider(height: 20),

            // Like, Comment, Share buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _actionButton(Icons.thumb_up_alt_outlined, 'Like'),
                _actionButton(Icons.comment_outlined, 'Comment'),
                _actionButton(Icons.share_outlined, 'Share'),
              ],
            ),

            const Divider(height: 20),

            // Write a comment
            Row(
              children: [
                const CircleAvatar(
                  radius: 16,
                  child: Icon(Icons.person, size: 18),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Write a comment...',
                      filled: true,
                      fillColor: AppColors.background,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionButton(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, color: AppColors.grey, size: 18),
        const SizedBox(width: 5),
        CustomText(
          text: label,
          color: AppColors.grey,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ],
    );
  }
}
