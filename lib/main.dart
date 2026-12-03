import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'constants.dart';
import 'screens/home_screen.dart';
import 'screens/newsfeed_screen.dart';
import 'screens/notification_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(
        AppConstants.designWidth,
        AppConstants.designHeight,
      ),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: AppConstants.appName,
        theme: _buildTheme(),
        initialRoute: '/home',
        routes: {
          '/home': (context) => const HomeScreen(),
          '/newsfeed': (context) => const NewsfeedScreen(),
          '/notifications': (context) => const NotificationScreen(),
        },
      ),
    );
  }
}

ThemeData _buildTheme() {
  return ThemeData(
    scaffoldBackgroundColor: AppColors.background,
    useMaterial3: true,
    fontFamily: 'Arial',
    dividerColor: AppColors.lightGrey,
    canvasColor: AppColors.background,
    textTheme: ThemeData.dark(useMaterial3: true).textTheme.apply(
      bodyColor: AppColors.white,
      displayColor: AppColors.white,
    ),
    iconTheme: const IconThemeData(color: AppColors.white),
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.facebookBlue,
      surface: AppColors.background,
      primary: AppColors.facebookBlue,
      brightness: Brightness.dark,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.black,
      foregroundColor: AppColors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.white,
      selectedItemColor: AppColors.facebookBlue,
      unselectedItemColor: AppColors.grey,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),
  );
}
