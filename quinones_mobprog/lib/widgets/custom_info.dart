import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'app_image.dart';
import 'custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    this.description,
    this.profileImage,
    this.post,
    this.icon,
  });

  final String name;
  final String? profileImage;
  final String? description;
  final String? post;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(15.w),
      child: Row(
        children: [
          CircleAvatar(
            radius: 23.r,
            backgroundColor: AppColors.lightGrey,
            child: ClipOval(
              child: AppImage(
                source: profileImage,
                width: 46.r,
                height: 46.r,
                fallbackIcon: icon ?? Icons.person,
              ),
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
                if (post?.trim().isNotEmpty ?? false)
                  CustomText(
                    text: post!,
                    fontSize: 13,
                    color: AppColors.textPrimary,
                  ),
                if (description?.trim().isNotEmpty ?? false)
                  CustomText(
                    text: description!,
                    fontSize: 13,
                    color: AppColors.darkGrey,
                  ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          const Icon(Icons.more_horiz, color: AppColors.darkGrey),
        ],
      ),
    );
  }
}
