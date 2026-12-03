import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quinones_mobprog/widgets/newsfeed_card.dart';

void main() {
  testWidgets('like toggles the count and comment focuses the input', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: NewsfeedCard(
            name: 'Test User',
            date: 'Today',
            post: 'Test post',
            likes: 100,
          ),
        ),
      ),
    );

    expect(find.text('100'), findsOneWidget);

    await tester.tap(find.text('Like'));
    await tester.pump();
    expect(find.text('101'), findsOneWidget);

    await tester.tap(find.text('Like'));
    await tester.pump();
    expect(find.text('100'), findsOneWidget);

    await tester.tap(find.text('Comment'));
    await tester.pump();
    expect(
      tester.widget<TextField>(find.byType(TextField)).focusNode!.hasFocus,
      isTrue,
    );
  });
}
