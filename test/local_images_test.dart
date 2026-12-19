import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:instagram/home.dart';

void main() {
  testWidgets('story avatars use unique named assets without overflow', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: StoriesBar())),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('ryo'), findsOneWidget);
    expect(find.text('nijika'), findsOneWidget);

    final avatars = tester
        .widgetList<LocalAvatar>(find.byType(LocalAvatar))
        .where((avatar) => avatar.fallbackLabel != null)
        .map((avatar) => avatar.fallbackLabel)
        .toList();
    expect(avatars.toSet(), hasLength(7));
  });
}
