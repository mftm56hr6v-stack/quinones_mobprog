import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class NewsFeedCard extends StatefulWidget {
  const NewsFeedCard({
    super.key,
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    required this.comments,
    this.profileImageAsset,
    this.imageAsset,
    required this.onLike,
    required this.onUnlike,
    required this.onComment,
  });

  final String authorName;
  final String date;
  final String text;
  final int likes;
  final int comments;
  final String? profileImageAsset;
  final String? imageAsset;
  final VoidCallback onLike;
  final VoidCallback onUnlike;
  final VoidCallback onComment;

  @override
  State<NewsFeedCard> createState() => _NewsFeedCardState();
}

class _NewsFeedCardState extends State<NewsFeedCard> {
  bool _liked = false;
  final TextEditingController _commentController = TextEditingController();
  final FocusNode _commentFocusNode = FocusNode();

  @override
  void dispose() {
    _commentController.dispose();
    _commentFocusNode.dispose();
    super.dispose();
  }

  void _toggleLike() {
    setState(() {
      _liked = !_liked;
    });
    if (_liked) {
      widget.onLike();
    } else {
      widget.onUnlike();
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      elevation: 1,
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4.r),
        side: const BorderSide(color: AppColors.border, width: 0.3),
      ),
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.medium.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20.r,
                  backgroundColor: AppColors.lightGrey,
                  backgroundImage: widget.profileImageAsset == null
                      ? null
                      : AssetImage(widget.profileImageAsset!),
                  child: widget.profileImageAsset == null
                      ? const Icon(Icons.person, color: AppColors.grey)
                      : null,
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.authorName,
                        fontWeight: FontWeight.bold,
                      ),
                      CustomText(
                        text: widget.date,
                        fontSize: 13,
                        color: AppColors.grey,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz, color: AppColors.grey),
              ],
            ),
            SizedBox(height: 10.h),
            CustomText(text: widget.text),
            if (widget.imageAsset != null) ...[
              SizedBox(height: 10.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: Image.asset(
                  widget.imageAsset!,
                  width: double.infinity,
                  height: 200.h,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: double.infinity,
                      height: 200.h,
                      color: AppColors.lightGrey,
                      alignment: Alignment.center,
                      child: const CustomText(
                        text: 'Post image unavailable',
                        color: AppColors.grey,
                      ),
                    );
                  },
                ),
              ),
            ],
            SizedBox(height: 10.h),
            Row(
              children: [
                const Icon(
                  Icons.thumb_up,
                  color: AppColors.facebookBlue,
                  size: 18,
                ),
                SizedBox(width: 4.w),
                CustomText(text: '${widget.likes}'),
                const Spacer(),
                CustomText(
                  text: 'Comments ${widget.comments}  Shares',
                  fontSize: 13,
                  color: AppColors.grey,
                ),
              ],
            ),
            const Divider(),
            Row(
              children: [
                Expanded(
                  child: _ActionButton(
                    icon: _liked ? Icons.thumb_up : Icons.thumb_up_outlined,
                    label: 'Like',
                    color: _liked ? AppColors.facebookBlue : AppColors.grey,
                    onTap: _toggleLike,
                  ),
                ),
                Expanded(
                  child: _ActionButton(
                    icon: Icons.comment_outlined,
                    label: 'Comment',
                    onTap: _commentFocusNode.requestFocus,
                  ),
                ),
                Expanded(
                  child: _ActionButton(
                    icon: Icons.share_outlined,
                    label: 'Share',
                    onTap: () => _showMessage('Share selected'),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            TextField(
              controller: _commentController,
              focusNode: _commentFocusNode,
              decoration: InputDecoration(
                hintText: 'Write a comment...',
                filled: true,
                fillColor: AppColors.lightGrey,
                isDense: true,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12.w,
                  vertical: 9.h,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20.r),
                  borderSide: BorderSide.none,
                ),
              ),
              onSubmitted: (value) {
                if (value.trim().isNotEmpty) {
                  _commentController.clear();
                  widget.onComment();
                  _showMessage('Comment posted');
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color = AppColors.grey,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onTap,
      icon: Icon(icon, color: color, size: 20),
      label: CustomText(text: label, color: color),
      style: TextButton.styleFrom(
        foregroundColor: color,
        padding: EdgeInsets.symmetric(horizontal: 8.w),
      ),
    );
  }
}
