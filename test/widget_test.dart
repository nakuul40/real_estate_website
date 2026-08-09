// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:real_estate_website/main.dart';

void main() {
  testWidgets('tapping a navigation item scrolls to its section', (
    WidgetTester tester,
  ) async {
    final view = tester.view;
    view.physicalSize = const Size(1440, 1600);
    view.devicePixelRatio = 1.0;
    addTearDown(() {
      view.resetPhysicalSize();
      view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const RealEstateApp());
    await tester.pumpAndSettle();

    final scrollView = tester.widget<SingleChildScrollView>(
      find.byType(SingleChildScrollView),
    );

    expect(scrollView.controller, isNotNull);

    await tester.tap(find.byKey(const ValueKey('nav-contact')));
    await tester.pumpAndSettle();

    expect(scrollView.controller!.offset, greaterThan(0));
  });
}
