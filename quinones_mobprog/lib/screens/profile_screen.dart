import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/app_image.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  int _updateLikes = 100;
  int _updateComments = 0;
  int _lancePostLikes = 0;
  int _lancePostComments = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _likeUpdate() {
    setState(() {
      _updateLikes += 1;
    });
  }

  void _unlikeUpdate() {
    setState(() {
      _updateLikes -= 1;
    });
  }

  void _commentOnUpdate() {
    setState(() {
      _updateComments += 1;
    });
  }

  void _likeLancePost() {
    setState(() {
      _lancePostLikes += 1;
    });
  }

  void _unlikeLancePost() {
    setState(() {
      _lancePostLikes -= 1;
    });
  }

  void _commentOnLancePost() {
    setState(() {
      _lancePostComments += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 230.h,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 180.h,
                child: Image.asset(
                  'assets/images/coverp.png',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: AppColors.lightGrey,
                    alignment: Alignment.center,
                    child: const Icon(Icons.image, color: AppColors.grey),
                  ),
                ),
              ),
              Positioned(
                left: 20.w,
                bottom: 0,
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 54.r,
                      backgroundColor: AppColors.background,
                      child: CircleAvatar(
                        radius: 49.r,
                        backgroundColor: AppColors.lightGrey,
                        backgroundImage: const AssetImage(
                          'assets/images/pfp1.png',
                        ),
                      ),
                    ),
                    Positioned(
                      right: 2.w,
                      bottom: 2.h,
                      child: CircleAvatar(
                        radius: 15.r,
                        backgroundColor: AppColors.lightGrey,
                        child: const Icon(
                          Icons.camera_alt,
                          size: 16,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 4.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomText(
                text: 'Lance Quinones',
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              SizedBox(height: 8.h),
              Wrap(
                spacing: 8.w,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  const CustomText(
                    text: '69',
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                  const CustomText(
                    text: 'followers',
                    fontSize: 15,
                    color: AppColors.grey,
                  ),
                  Icon(Icons.circle, size: 5.r, color: AppColors.grey),
                  const CustomText(
                    text: '1m',
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                  const CustomText(
                    text: 'following',
                    fontSize: 15,
                    color: AppColors.grey,
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      buttonName: 'Follow',
                      fontColor: AppColors.white,
                      onPressed: () {},
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: CustomButton(
                      buttonName: 'Message',
                      buttonType: 'outlined',
                      fontColor: AppColors.textPrimary,
                      outlineColor: AppColors.border,
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        TabBar(
          controller: _tabController,
          indicatorColor: AppColors.brandPrimary,
          labelColor: AppColors.brandPrimary,
          unselectedLabelColor: AppColors.grey,
          tabs: const [
            Tab(text: 'Posts'),
            Tab(text: 'About'),
            Tab(text: 'Photos'),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [_posts(), _about(), _photos()],
          ),
        ),
      ],
    );
  }

  Widget _posts() {
    return ListView(
      padding: EdgeInsets.only(top: 6.h),
      children: [
        PostCard(
          authorName: 'Lance Quinones',
          date: 'December 10, 2026',
          text: 'Update from Los Angeles.',
          likes: _updateLikes,
          comments: _updateComments,
          profileImage: 'assets/images/pfp1.png',
          image: 'assets/images/losA.png',
          onLike: _likeUpdate,
          onUnlike: _unlikeUpdate,
          onComment: _commentOnUpdate,
        ),
        PostCard(
          authorName: 'Lance Quinones',
          date: 'December 10, 2026',
          text: 'This is Lance.',
          likes: _lancePostLikes,
          comments: _lancePostComments,
          profileImage: 'assets/images/pfp1.png',
          onLike: _likeLancePost,
          onUnlike: _unlikeLancePost,
          onComment: _commentOnLancePost,
        ),
      ],
    );
  }

  Widget _about() {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: const Column(
        children: [
          CustomInfo(
            name: 'Lives in',
            post: 'Mandaluyong',
            icon: Icons.location_on,
          ),
          CustomInfo(
            name: 'Studies at',
            post: 'National University',
            icon: Icons.school,
          ),
          CustomInfo(
            name: 'Relationship status',
            post: "It's complicated",
            icon: Icons.favorite,
          ),
        ],
      ),
    );
  }

  Widget _photos() {
    return GridView.count(
      padding: EdgeInsets.all(12.w),
      crossAxisCount: 1,
      crossAxisSpacing: 10.w,
      mainAxisSpacing: 10.h,
      children: const [_ProfilePhoto(source: 'assets/images/losA.png')],
    );
  }
}

class _ProfilePhoto extends StatelessWidget {
  const _ProfilePhoto({required this.source});

  final String source;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8.r),
      child: AppImage(source: source, fit: BoxFit.cover),
    );
  }
}
