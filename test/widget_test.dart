import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:app_store/main.dart'; // اسم الباكيج حسب pubspec.yaml (name: app_store)

void main() {
  testWidgets('app builds', (WidgetTester tester) async {
    await tester.pumpWidget(const StoreApp());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}