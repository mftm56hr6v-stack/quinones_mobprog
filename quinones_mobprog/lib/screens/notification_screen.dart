import 'package:flutter/material.dart';

import '../widgets/custom_info.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const List<_NotificationData> _notifications = [
    _NotificationData(
      name: 'Drake',
      profileImage: 'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
      description: 'Drake liked your recent photo.',
    ),
    _NotificationData(
      name: 'Playboi Carti',
      profileImage: 'assets/images/carti.png',
      description: 'Playboi Carti commented: Looking good!',
    ),
    _NotificationData(
      name: 'Kanye West',
      profileImage: 'assets/images/kanye.png',
      description: 'Kanye West mentioned you in a post.',
    ),
    _NotificationData(
      name: 'Travis Scott',
      profileImage: 'assets/images/travis.png',
      description: 'Travis Scott reacted to your update.',
    ),
    _NotificationData(
      name: 'The Weeknd',
      profileImage: 'assets/images/theweekend.png',
      description: 'The Weeknd commented on your post.',
    ),
    _NotificationData(
      name: 'Justin Bieber',
      profileImage: 'assets/images/justin.png',
      description: 'Justin Bieber and 3 others liked your photo.',
    ),
    _NotificationData(
      name: 'Bruno Mars',
      profileImage: 'assets/images/bruno.png',
      description: 'Bruno Mars replied to your comment.',
    ),
    _NotificationData(
      name: 'Ariana Grande',
      profileImage: 'assets/images/ariana.png',
      description: 'Ariana Grande mentioned you in a post.',
    ),
    _NotificationData(
      name: 'Drake',
      profileImage: 'assets/images/drake.png',
      description: 'Drake reacted to your post.',
    ),
    _NotificationData(
      name: 'Playboi Carti',
      profileImage: 'assets/images/carti.png',
      description: 'Playboi Carti commented: Great shot!',
    ),
    _NotificationData(
      name: 'Kanye West',
      profileImage: 'assets/images/kanye.png',
      description: 'Kanye West liked your recent update.',
    ),
    _NotificationData(
      name: 'Travis Scott',
      profileImage: 'assets/images/travis.png',
      description: 'Travis Scott invited you to join the conversation.',
    ),
    _NotificationData(
      name: 'The Weeknd',
      profileImage: 'assets/images/theweekend.png',
      description: 'The Weeknd and 2 others reacted to your photo.',
    ),
    _NotificationData(
      name: 'Justin Bieber',
      profileImage: 'assets/images/justin.png',
      description: 'Justin Bieber replied to your post.',
    ),
    _NotificationData(
      name: 'Bruno Mars',
      profileImage: 'assets/images/bruno.png',
      description: 'Bruno Mars mentioned you in a comment.',
    ),
    _NotificationData(
      name: 'Ariana Grande',
      profileImage: 'assets/images/ariana.png',
      description: 'Ariana Grande liked your project update.',
    ),
    _NotificationData(
      name: 'Drake',
      profileImage: 'assets/images/drake.png',
      description: 'Drake commented on your photo.',
    ),
    _NotificationData(
      name: 'Playboi Carti',
      profileImage: 'assets/images/carti.png',
      description: 'Playboi Carti reacted to your post.',
    ),
    _NotificationData(
      name: 'Kanye West',
      profileImage: 'assets/images/kanye.png',
      description: 'Kanye West shared a comment on your update.',
    ),
    _NotificationData(
      name: 'Travis Scott',
      profileImage: 'assets/images/travis.png',
      description: 'Travis Scott and 5 others liked your photo.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: _notifications.length,
      itemBuilder: (context, index) {
        final notification = _notifications[index];
        return CustomInfo(
          name: notification.name,
          profileImage: notification.profileImage,
          description: notification.description,
        );
      },
      separatorBuilder: (context, index) => const Divider(height: 1),
    );
  }
}

class _NotificationData {
  const _NotificationData({
    required this.name,
    required this.profileImage,
    required this.description,
  });

  final String name;
  final String profileImage;
  final String description;
}
