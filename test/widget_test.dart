// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:netflix_clone/screens/splash_screen.dart';

void main() {
  testWidgets('App renders SplashScreen with logo and loading gif', (WidgetTester tester) async {
    // Build SplashScreen inside MaterialApp
    await tester.pumpWidget(const MaterialApp(home: SplashScreen()));

    // Verify that SplashScreen images (logo and loading gif) are loaded in tree
    expect(find.byType(Image), findsNWidgets(2));
  });
}
