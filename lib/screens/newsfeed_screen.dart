import 'package:flutter/material.dart';

import '../constants.dart';
import '../widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  static const List<_NewsfeedPost> _posts = [
    _NewsfeedPost(
      name: 'Lance Quinones',
      date: 'November 23 at 5:00 PM',
      post: 'Hi Guys!. This is lansssss',
      likes: 100,
      comments: 15,
    ),
    _NewsfeedPost(
      name: 'Postor Arjay',
      date: 'November 23 at 4:30 PM',
      post: 'Fs Lambo Urus',
      imageUrl: 'assets/images/pasted_image.png',
      profileImage: 'https://i.pravatar.cc/150?img=12',
      likes: 200,
      comments: 25,
    ),
    _NewsfeedPost(
      name: 'Mika Santos',
      date: 'November 22 at 8:15 PM',
      post: 'Sunset walks are always a good idea.',
      likes: 48,
      comments: 6,
    ),
    _NewsfeedPost(
      name: 'Joshua Reyes',
      date: 'November 22 at 2:40 PM',
      post: 'Finished our group project. Great work, everyone!',
      likes: 73,
      comments: 12,
    ),
    _NewsfeedPost(
      name: 'Andrea Cruz',
      date: 'November 21 at 6:05 PM',
      post: 'A little coffee break before getting back to studying.',
      likes: 31,
      comments: 4,
    ),
    _NewsfeedPost(
      name: 'Paolo Garcia',
      date: 'November 21 at 10:30 AM',
      post: 'Weekend ride with the crew.',
      imageUrl: 'assets/images/pasted_image.png',
      likes: 95,
      comments: 18,
    ),
    _NewsfeedPost(
      name: 'Sofia Mendoza',
      date: 'November 20 at 7:20 PM',
      post: 'Today was full of small wins. Keep going!',
      likes: 56,
      comments: 9,
    ),
    _NewsfeedPost(
      name: 'Ethan Flores',
      date: 'November 20 at 1:10 PM',
      post: 'Sharing some highlights from our campus event.',
      likes: 82,
      comments: 14,
    ),
    _NewsfeedPost(
      name: 'Gabriella Lim',
      date: 'November 19 at 5:45 PM',
      post: 'Trying a new recipe this evening. Wish me luck!',
      likes: 42,
      comments: 7,
    ),
    _NewsfeedPost(
      name: 'Noah Torres',
      date: 'November 19 at 9:00 AM',
      post: 'Good morning, Q connect! Have a great day.',
      likes: 64,
      comments: 11,
    ),
    _NewsfeedPost(
      name: 'Friend 1',
      date: 'November 18 at 3:30 PM',
      post: 'Another day, another memory worth sharing.',
      likes: 36,
      comments: 5,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: _posts.length,
        itemBuilder: (context, index) {
          final post = _posts[index];
          return NewsfeedCard(
            name: post.name,
            date: post.date,
            post: post.post,
            imageUrl: post.imageUrl,
            profileImage: post.profileImage,
            likes: post.likes,
            comments: post.comments,
          );
        },
      ),
    );
  }
}

class _NewsfeedPost {
  const _NewsfeedPost({
    required this.name,
    required this.date,
    required this.post,
    required this.likes,
    required this.comments,
    this.imageUrl,
    this.profileImage,
  });

  final String name;
  final String date;
  final String post;
  final int likes;
  final int comments;
  final String? imageUrl;
  final String? profileImage;
}
