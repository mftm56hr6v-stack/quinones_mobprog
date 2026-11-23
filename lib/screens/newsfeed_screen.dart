import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      body: ListView(
        padding: const EdgeInsets.all(10),
        children: const [
          NewsfeedCard(
            name: 'Lance Quinones',
            date: 'November 23 at 5:00 PM',
            post:
                'Hi Guys!. '
                'This is lansssss',
            likes: 100,
            comments: 15,
          ),

          NewsfeedCard(
            name: 'Postor Arjay',
            date: 'November 23 at 4:30 PM',
            post: 'Fs Lambo Urus',
            imageUrl: 'assets/images/pasted_image.png',
            profileImage: 'https://i.pravatar.cc/150?img=12',
            likes: 200,
            comments: 25,
          ),
        ],
      ),
    );
  }
}
