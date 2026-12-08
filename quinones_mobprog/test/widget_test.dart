// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:quinones_mobprog/main.dart';

void main() {
  testWidgets('shows the two posts with their author and post content', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Lance Quinones'), findsOneWidget);
    expect(find.text('November 30, 2026'), findsOneWidget);
    expect(find.text('This is Lansssss!'), findsOneWidget);
    expect(find.text('Postor Arjay'), findsOneWidget);
    expect(find.text('December 1, 2026'), findsOneWidget);
    expect(find.text('FS Lamborgini urus!'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
    final avatars = tester.widgetList<CircleAvatar>(find.byType(CircleAvatar));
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
}
