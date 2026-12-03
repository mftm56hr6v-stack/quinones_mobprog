import 'package:flutter/material.dart';

import '../constants.dart';
import 'custom_text.dart';

class NewsfeedCard extends StatefulWidget {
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
  State<NewsfeedCard> createState() => _NewsfeedCardState();
}

class _NewsfeedCardState extends State<NewsfeedCard> {
  late int _likes;
  bool _isLiked = false;
  final FocusNode _commentFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _likes = widget.likes;
  }

  @override
  void dispose() {
    _commentFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.surface,
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: AppColors.lightGrey, width: 0.8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile information
            Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: AppColors.lightGrey,
                  backgroundImage: widget.profileImage != null
                      ? NetworkImage(widget.profileImage!)
                      : null,
                  child: widget.profileImage == null
                      ? const Icon(Icons.person, color: AppColors.grey)
                      : null,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.name,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                      CustomText(
                        text: widget.date,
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
            CustomText(text: widget.post, fontSize: 14),

            // Optional post image
            if (widget.imageUrl != null && widget.imageUrl!.isNotEmpty) ...[
              const SizedBox(height: 12),
              widget.imageUrl!.startsWith('http')
                  ? Image.network(
                      widget.imageUrl!,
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
                      widget.imageUrl!,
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
                  text: _likes.toString(),
                  color: AppColors.grey,
                  fontSize: 12,
                ),
                const Spacer(),
                CustomText(
                  text: '${widget.comments} comments',
                  color: AppColors.grey,
                  fontSize: 12,
                ),
              ],
            ),

            const Divider(height: 20),

            // Like and comment actions
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                NewsfeedActionButton(
                  icon: _isLiked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                  label: 'Like',
                  isSelected: _isLiked,
                  onPressed: () {
                    setState(() {
                      _isLiked = !_isLiked;
                      _likes += _isLiked ? 1 : -1;
                    });
                  },
                ),
                NewsfeedActionButton(
                  icon: Icons.comment_outlined,
                  label: 'Comment',
                  onPressed: () => _commentFocusNode.requestFocus(),
                ),
              ],
            ),

            const Divider(height: 20),

            // Write a comment
            Row(
              children: [
                const CircleAvatar(
                  radius: 16,
                  backgroundColor: AppColors.lightGrey,
                  child: Icon(Icons.person, size: 18, color: AppColors.grey),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    focusNode: _commentFocusNode,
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
}

class NewsfeedActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onPressed;

  const NewsfeedActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: TextButton.styleFrom(
        foregroundColor: isSelected ? AppColors.facebookBlue : AppColors.grey,
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
      ),
    );
  }
}
