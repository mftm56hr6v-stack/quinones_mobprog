import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    required this.comments,
    this.profileImageAsset,
    this.imageAsset,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  int comments;
  final String? profileImageAsset;
  final String? imageAsset;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = [
    Post(
      authorName: 'Lance Quinones',
      date: 'November 30, 2026',
      text:
          'This is Lansssss!',
      likes: 100,
      comments: 0,
      profileImageAsset: 'assets/images/pfp1.png',
      imageAsset: null,
    ),
    Post(
      authorName: 'Postor Arjay',
      date: 'December 1, 2026',
      text:
          'FS Lamborgini urus!',
      likes: 200,
      comments: 0,
      profileImageAsset: 'assets/images/pfp2.png',
      imageAsset: 'assets/images/post_image.png',
    ),
  ];

  void _likePost(int index) {
    setState(() {
      _posts[index].likes += 1;
    });
  }

  void _unlikePost(int index) {
    setState(() {
      _posts[index].likes -= 1;
    });
  }

  void _commentOnPost(int index) {
    setState(() {
      _posts[index].comments += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          comments: post.comments,
          profileImageAsset: post.profileImageAsset,
          imageAsset: post.imageAsset,
          onLike: () => _likePost(index),
          onUnlike: () => _unlikePost(index),
          onComment: () => _commentOnPost(index),
        );
      },
    );
  }
}
