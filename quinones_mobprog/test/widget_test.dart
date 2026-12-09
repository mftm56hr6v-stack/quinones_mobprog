// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:quinones_mobprog/constants.dart';
import 'package:quinones_mobprog/main.dart';
import 'package:quinones_mobprog/screens/newsfeed_screen.dart';
import 'package:quinones_mobprog/screens/notification_screen.dart';
import 'package:quinones_mobprog/screens/profile_screen.dart';
import 'package:quinones_mobprog/widgets/app_image.dart';
import 'package:quinones_mobprog/widgets/post_card.dart';

void main() {
  testWidgets('shows the first posts with their author and post content', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Q Connect'), findsOneWidget);
    expect(find.text('Lance Quinones'), findsOneWidget);
    expect(find.text('November 30, 2026'), findsOneWidget);
    expect(find.text('This is Lansssss!'), findsOneWidget);
    expect(find.text('Postor Arjay'), findsOneWidget);
    expect(find.text('December 1, 2026'), findsOneWidget);
    expect(find.text('FS Lamborgini urus!'), findsOneWidget);
    final feedScreen = find.byType(NewsFeedScreen);
    final feedCards = find.descendant(
      of: feedScreen,
      matching: find.byType(Card),
    );
    final firstCardAvatar = tester.widget<AppImage>(
      find
          .descendant(of: feedCards.first, matching: find.byType(AppImage))
          .first,
    );
    expect(firstCardAvatar.source, 'assets/images/pfp1.png');
    final secondCardAvatar = tester.widget<AppImage>(
      find
          .descendant(of: feedCards.at(1), matching: find.byType(AppImage))
          .first,
    );
    expect(secondCardAvatar.source, 'assets/images/pfp2.png');
    expect(
      find.descendant(of: feedScreen, matching: find.byType(TextButton)),
      findsNWidgets(6),
    );
    expect(
      find.descendant(
        of: feedScreen,
        matching: find.text('Write a comment...'),
      ),
      findsNWidgets(2),
    );
    final firstCommentField = find
        .descendant(of: feedScreen, matching: find.byType(TextField))
        .first;
    expect(
      find.ancestor(of: firstCommentField, matching: find.byType(Card)),
      findsNothing,
    );
    expect(
      tester.getTopLeft(firstCommentField).dy,
      greaterThan(tester.getBottomLeft(feedCards.first).dy),
    );
    final likeCountIcon = tester.widget<Icon>(
      find
          .descendant(of: feedScreen, matching: find.byIcon(Icons.thumb_up))
          .first,
    );
    expect(likeCountIcon.color, AppColors.grey);
    final commentLabel = tester.widget<Text>(
      find.descendant(of: feedScreen, matching: find.text('Comment')).first,
    );
    expect(commentLabel.maxLines, 1);
    expect(commentLabel.softWrap, false);
  });

  testWidgets('liking and submitting a comment update the post counts', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(
      find
          .descendant(
            of: find.byType(NewsFeedScreen),
            matching: find.text('Like'),
          )
          .first,
    );
    await tester.pump();
    expect(find.text('101'), findsOneWidget);

    await tester.enterText(
      find
          .descendant(
            of: find.byType(NewsFeedScreen),
            matching: find.byType(TextField),
          )
          .first,
      'Nice post!',
    );
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();

    expect(find.text('Comments 1  Shares'), findsOneWidget);
  });

  testWidgets('opens and scrolls the notifications tab and profile tab', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Notifications'));
    await tester.pumpAndSettle();

    expect(find.byType(NotificationScreen), findsOneWidget);
    expect(find.text('Drake'), findsOneWidget);
    final notificationImages = find.descendant(
      of: find.byType(NotificationScreen),
      matching: find.byType(AppImage),
    );
    final drakeAvatar = tester.widget<AppImage>(notificationImages.first);
    expect(
      drakeAvatar.source,
      'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
    );

    final notificationList = find.descendant(
      of: find.byType(NotificationScreen),
      matching: find.byType(ListView),
    );
    await tester.drag(notificationList, const Offset(0, -5000));
    await tester.pumpAndSettle();
    expect(find.text('Travis Scott'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    final profileScreen = find.byType(ProfileScreen);
    expect(profileScreen, findsOneWidget);
    expect(
      find.descendant(of: profileScreen, matching: find.text('Lance Quinones')),
      findsWidgets,
    );
    expect(
      find.descendant(of: profileScreen, matching: find.text('69')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: profileScreen, matching: find.text('1m')),
      findsOneWidget,
    );
    expect(find.text('Posts'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
    expect(find.text('Photos'), findsOneWidget);
    final profilePosts = find.descendant(
      of: profileScreen,
      matching: find.byType(PostCard),
    );
    expect(profilePosts, findsOneWidget);
    expect(
      tester.widget<PostCard>(profilePosts.first).text,
      'Update from Los Angeles.',
    );
    final updateImages = find.descendant(
      of: profilePosts.first,
      matching: find.byType(AppImage),
    );
    expect(
      tester.widget<AppImage>(updateImages.at(1)).source,
      'assets/images/losA.png',
    );
    final profilePostList = find.descendant(
      of: profileScreen,
      matching: find.byType(ListView),
    );
    await tester.drag(profilePostList, const Offset(0, -1200));
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: profileScreen, matching: find.text('This is Lance.')),
      findsOneWidget,
    );

    await tester.tap(
      find.descendant(of: profileScreen, matching: find.text('About')),
    );
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: profileScreen, matching: find.text('Mandaluyong')),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: profileScreen,
        matching: find.text('National University'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: profileScreen,
        matching: find.text("It's complicated"),
      ),
      findsOneWidget,
    );

    await tester.tap(
      find.descendant(of: profileScreen, matching: find.text('Photos')),
    );
    await tester.pumpAndSettle();
    final photoGrid = find.descendant(
      of: profileScreen,
      matching: find.byType(GridView),
    );
    expect(photoGrid, findsOneWidget);
    final photoGridWidget = tester.widget<GridView>(photoGrid);
    final photoTiles =
        photoGridWidget.childrenDelegate as SliverChildListDelegate;
    expect(photoTiles.children, hasLength(1));
  });

  testWidgets('supports network and asset images and empty-source fallback', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: AppImage(source: 'assets/images/pfp1.png')),
    );
    expect(tester.widget<Image>(find.byType(Image)).image, isA<AssetImage>());

    await tester.pumpWidget(
      const MaterialApp(
        home: AppImage(source: 'https://example.com/profile.png'),
      ),
    );
    expect(tester.widget<Image>(find.byType(Image)).image, isA<NetworkImage>());

    await tester.pumpWidget(const MaterialApp(home: AppImage(source: '  ')));
    expect(find.byIcon(Icons.image), findsOneWidget);
  });
}
