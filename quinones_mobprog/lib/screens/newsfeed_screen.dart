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
      text: 'This is Lansssss!',
      likes: 100,
      comments: 0,
      profileImageAsset: 'assets/images/pfp1.png',
      imageAsset: null,
    ),
    Post(
      authorName: 'Postor Arjay',
      date: 'December 1, 2026',
      text: 'FS Lamborgini urus!',
      likes: 200,
      comments: 0,
      profileImageAsset: 'assets/images/pfp2.png',
      imageAsset: 'assets/images/post_image.png',
    ),
    Post(
      authorName: 'Drake',
      date: 'December 2, 2026',
      text:
          'I just apologized to my refrigerator for opening it 17 times like something new was gonna spawn.',
      likes: 48,
      comments: 6,
      profileImageAsset: 'assets/images/drake.png',
    ),
    Post(
      authorName: 'Playboi Carti',
      date: 'December 3, 2026',
      text: 'my mom said clean my room so i moved to another room',
      likes: 73,
      comments: 12,
      profileImageAsset: 'assets/images/carti.png',
    ),
    Post(
      authorName: 'Kanye West',
      date: 'December 4, 2026',
      text:
          "I argued with my GPS today. It said turn left. I said don't tell me what to do.",
      likes: 35,
      comments: 9,
      profileImageAsset: 'assets/images/kanye.png',
    ),
    Post(
      authorName: 'Travis Scott',
      date: 'December 5, 2026',
      text:
          "bro I waved back at someone who wasn't waving at me. I'm moving countries.",
      likes: 91,
      comments: 4,
      profileImageAsset: 'assets/images/travis.png',
    ),
    Post(
      authorName: 'The Weeknd',
      date: 'December 6, 2026',
      text:
          'I put my phone on airplane mode and threw it in the air. Now what.',
      likes: 62,
      comments: 8,
      profileImageAsset: 'assets/images/theweekend.png',
    ),
    Post(
      authorName: 'Justin Bieber',
      date: 'December 7, 2026',
      text: 'I sneezed so hard I saw my ancestors. They said go to sleep.',
      likes: 27,
      comments: 3,
      profileImageAsset: 'assets/images/justin.png',
    ),
    Post(
      authorName: 'Bruno Mars',
      date: 'December 8, 2026',
      text:
          "I accidentally made eye contact with a pigeon and now we're both uncomfortable.",
      likes: 106,
      comments: 15,
      profileImageAsset: 'assets/images/bruno.png',
    ),
    Post(
      authorName: 'Ariana Grande',
      date: 'December 9, 2026',
      text:
          "I said I was going to bed early. Anyway, it's 3 AM and I'm reorganizing my entire life.",
      likes: 54,
      comments: 7,
      profileImageAsset: 'assets/images/ariana.png',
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
