// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:test1/features/data/repositories/character_repository.dart';
import 'package:test1/features/data/sources/character_local_source.dart';
import 'package:test1/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    final localSource = CharacterLocalSource();
    final repository = CharacterRepository(localSource);

    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp(repository: repository));

    // Verify that our counter starts at 0.
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Tap the '+' icon and trigger a frame.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify that our counter has incremented.
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
