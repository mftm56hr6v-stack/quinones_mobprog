import 'package:flutter/material.dart';

import '../constants.dart';
import '../widgets/custom_text.dart';
import 'notification_screen.dart';
import 'newsfeed_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  static const List<String> _tabTitles = [
    AppConstants.appName,
    'Friends',
    'Notifications',
    'Profile',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.black,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        title: selectedIndex == 0
            ? _QBrand()
            : Text(
                _tabTitles[selectedIndex],
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.3,
                ),
              ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: AppColors.white, size: 23),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.message_outlined,
              color: AppColors.white,
              size: 23,
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: IndexedStack(
        index: selectedIndex,
        children: const [
          NewsfeedScreen(),
          _FriendsScreen(),
          NotificationScreen(),
          _ComingSoonScreen(
            icon: Icons.person_outline,
            message: 'Your profile is coming soon.',
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: AppColors.facebookBlue,
        unselectedItemColor: AppColors.grey,
        backgroundColor: AppColors.black,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        iconSize: 24,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people_outline),
            label: 'Friends',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_outlined),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _QBrand extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Q',
          style: TextStyle(
            color: AppColors.facebookBlue,
            fontSize: 30,
            height: 1,
            fontWeight: FontWeight.w900,
            letterSpacing: -2,
          ),
        ),
        SizedBox(width: 5),
        Text(
          'CONNECT',
          style: TextStyle(
            color: AppColors.white,
            fontSize: 16,
            fontWeight: FontWeight.w800,
            letterSpacing: 2,
          ),
        ),
      ],
    );
  }
}

class _FriendsScreen extends StatelessWidget {
  const _FriendsScreen();

  @override
  Widget build(BuildContext context) {
    const friends = ['Friend 1', 'Friend 2', 'Friend 3', 'Friend 4'];

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      itemCount: friends.length,
      separatorBuilder: (_, _) =>
          const Divider(height: 1, color: AppColors.lightGrey),
      itemBuilder: (context, index) {
        return ListTile(
          contentPadding: const EdgeInsets.symmetric(vertical: 6),
          leading: CircleAvatar(
            radius: 23,
            backgroundColor: AppColors.lightGrey,
            child: Text(
              '${index + 1}',
              style: const TextStyle(
                color: AppColors.facebookBlue,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          title: Text(
            friends[index],
            style: const TextStyle(
              color: AppColors.white,
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),
          subtitle: const Text(
            'Available',
            style: TextStyle(color: AppColors.grey, fontSize: 12),
          ),
          trailing: const Icon(
            Icons.chevron_right,
            color: AppColors.grey,
            size: 20,
          ),
        );
      },
    );
  }
}

class _ComingSoonScreen extends StatelessWidget {
  const _ComingSoonScreen({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 48, color: AppColors.facebookBlue),
          const SizedBox(height: 12),
          CustomText(text: message, fontSize: 16, color: AppColors.grey),
        ],
      ),
    );
  }
}
