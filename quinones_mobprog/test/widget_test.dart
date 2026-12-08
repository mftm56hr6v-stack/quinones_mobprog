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
import 'package:quinones_mobprog/screens/notification_screen.dart';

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
    expect(find.byType(Image), findsOneWidget);
    final avatars = tester.widgetList<CircleAvatar>(
      find.descendant(
        of: find.byType(Card),
        matching: find.byType(CircleAvatar),
      ),
    );
    expect(avatars, hasLength(2));
    expect(
      avatars.first.backgroundImage,
      isA<AssetImage>().having(
        (image) => image.assetName,
        'asset',
        'assets/images/pfp1.png',
      ),
    );
    expect(
      avatars.last.backgroundImage,
      isA<AssetImage>().having(
        (image) => image.assetName,
        'asset',
        'assets/images/pfp2.png',
      ),
    );
    expect(find.byType(TextButton), findsNWidgets(6));
    expect(find.text('Write a comment...'), findsNWidgets(2));
    final firstCommentField = find.byType(TextField).first;
    expect(
      find.ancestor(of: firstCommentField, matching: find.byType(Card)),
      findsNothing,
    );
    expect(
      tester.getTopLeft(firstCommentField).dy,
      greaterThan(tester.getBottomLeft(find.byType(Card).first).dy),
    );
    final likeCountIcon = tester.widget<Icon>(
      find.byIcon(Icons.thumb_up).first,
    );
    expect(likeCountIcon.color, AppColors.grey);
    final commentLabel = tester.widget<Text>(find.text('Comment').first);
    expect(commentLabel.maxLines, 1);
    expect(commentLabel.softWrap, false);
  });

  testWidgets('liking and submitting a comment update the post counts', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Like').first);
    await tester.pump();
    expect(find.text('101'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'Nice post!');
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
    final notificationAvatars = find.descendant(
      of: find.byType(NotificationScreen),
      matching: find.byType(CircleAvatar),
    );
    final drakeAvatar = tester.widget<CircleAvatar>(notificationAvatars.first);
    expect(
      drakeAvatar.backgroundImage,
      isA<AssetImage>().having(
        (image) => image.assetName,
        'asset',
        'assets/images/drake.png',
      ),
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
    expect(find.text('Your profile'), findsOneWidget);
  });
}
