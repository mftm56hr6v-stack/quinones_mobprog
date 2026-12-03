import 'package:flutter/material.dart';

import '../constants.dart';
import '../widgets/notification.dart' as notif;

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const List<_NotificationData> _notifications = [
    _NotificationData(
      name: 'Friend 1',
      post: 'a new photo',
      description: 'Friend 1 shared a photo.',
    ),
    _NotificationData(
      name: 'Friend 2',
      post: 'your update',
      description: 'Friend 2 liked your recent update.',
    ),
    _NotificationData(
      name: 'Friend 3',
      post: 'a comment',
      description: 'Friend 3 commented on your post.',
    ),
    _NotificationData(
      name: 'Friend 4',
      post: 'a new post',
      description: 'Friend 4 shared a new post.',
    ),
    _NotificationData(
      name: 'Friend 1',
      post: 'your photo',
      description: 'Friend 1 reacted to your photo.',
    ),
    _NotificationData(
      name: 'Friend 2',
      post: 'an event',
      description: 'Friend 2 invited you to an event.',
    ),
    _NotificationData(
      name: 'Friend 3',
      post: 'your update',
      description: 'Friend 3 liked your update.',
    ),
    _NotificationData(
      name: 'Friend 4',
      post: 'a comment',
      description: 'Friend 4 replied to your comment.',
    ),
    _NotificationData(
      name: 'Friend 1',
      post: 'a new post',
      description: 'Friend 1 shared a new post.',
    ),
    _NotificationData(
      name: 'Friend 2',
      post: 'your photo',
      description: 'Friend 2 commented on your photo.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      width: double.infinity,
      child: ListView.separated(
        itemCount: _notifications.length,
        itemBuilder: (context, index) {
          final notification = _notifications[index];
          return notif.Notification(
            name: notification.name,
            post: notification.post,
            description: notification.description,
          );
        },
        separatorBuilder: (context, index) =>
            const Divider(height: 1, indent: 16, endIndent: 16),
      ),
    );
  }
}

class _NotificationData {
  const _NotificationData({
    required this.name,
    required this.post,
    required this.description,
  });

  final String name;
  final String post;
  final String description;
}
