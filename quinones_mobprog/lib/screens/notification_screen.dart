import 'package:flutter/material.dart';

import '../widgets/notification.dart' as notif;

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const List<_NotificationData> _notifications = [
    _NotificationData(
      name: 'Drake',
      profileImageAsset: 'assets/images/drake.png',
      description: 'Drake liked your recent photo.',
    ),
    _NotificationData(
      name: 'Playboi Carti',
      profileImageAsset: 'assets/images/carti.png',
      description: 'Playboi Carti commented: Looking good!',
    ),
    _NotificationData(
      name: 'Kanye West',
      profileImageAsset: 'assets/images/kanye.png',
      description: 'Kanye West mentioned you in a post.',
    ),
    _NotificationData(
      name: 'Travis Scott',
      profileImageAsset: 'assets/images/travis.png',
      description: 'Travis Scott reacted to your update.',
    ),
    _NotificationData(
      name: 'The Weeknd',
      profileImageAsset: 'assets/images/theweekend.png',
      description: 'The Weeknd commented on your post.',
    ),
    _NotificationData(
      name: 'Justin Bieber',
      profileImageAsset: 'assets/images/justin.png',
      description: 'Justin Bieber and 3 others liked your photo.',
    ),
    _NotificationData(
      name: 'Bruno Mars',
      profileImageAsset: 'assets/images/bruno.png',
      description: 'Bruno Mars replied to your comment.',
    ),
    _NotificationData(
      name: 'Ariana Grande',
      profileImageAsset: 'assets/images/ariana.png',
      description: 'Ariana Grande mentioned you in a post.',
    ),
    _NotificationData(
      name: 'Drake',
      profileImageAsset: 'assets/images/drake.png',
      description: 'Drake reacted to your post.',
    ),
    _NotificationData(
      name: 'Playboi Carti',
      profileImageAsset: 'assets/images/carti.png',
      description: 'Playboi Carti commented: Great shot!',
    ),
    _NotificationData(
      name: 'Kanye West',
      profileImageAsset: 'assets/images/kanye.png',
      description: 'Kanye West liked your recent update.',
    ),
    _NotificationData(
      name: 'Travis Scott',
      profileImageAsset: 'assets/images/travis.png',
      description: 'Travis Scott invited you to join the conversation.',
    ),
    _NotificationData(
      name: 'The Weeknd',
      profileImageAsset: 'assets/images/theweekend.png',
      description: 'The Weeknd and 2 others reacted to your photo.',
    ),
    _NotificationData(
      name: 'Justin Bieber',
      profileImageAsset: 'assets/images/justin.png',
      description: 'Justin Bieber replied to your post.',
    ),
    _NotificationData(
      name: 'Bruno Mars',
      profileImageAsset: 'assets/images/bruno.png',
      description: 'Bruno Mars mentioned you in a comment.',
    ),
    _NotificationData(
      name: 'Ariana Grande',
      profileImageAsset: 'assets/images/ariana.png',
      description: 'Ariana Grande liked your project update.',
    ),
    _NotificationData(
      name: 'Drake',
      profileImageAsset: 'assets/images/drake.png',
      description: 'Drake commented on your photo.',
    ),
    _NotificationData(
      name: 'Playboi Carti',
      profileImageAsset: 'assets/images/carti.png',
      description: 'Playboi Carti reacted to your post.',
    ),
    _NotificationData(
      name: 'Kanye West',
      profileImageAsset: 'assets/images/kanye.png',
      description: 'Kanye West shared a comment on your update.',
    ),
    _NotificationData(
      name: 'Travis Scott',
      profileImageAsset: 'assets/images/travis.png',
      description: 'Travis Scott and 5 others liked your photo.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: _notifications.length,
      itemBuilder: (context, index) {
        final notification = _notifications[index];
        return notif.Notification(
          name: notification.name,
          profileImageAsset: notification.profileImageAsset,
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
    required this.profileImageAsset,
    required this.description,
  });

  final String name;
  final String profileImageAsset;
  final String description;
}
