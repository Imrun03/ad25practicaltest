import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:test2/main.dart';

void main() {
  testWidgets('App launches smoke test', (WidgetTester tester) async {

    await tester.pumpWidget(const MyApp());

    expect(find.text('Student Digital ID'), findsOneWidget);

    expect(find.text('Student List Page'), findsOneWidget);

    expect(find.text('Irfan Imran'), findsOneWidget);
  });
}
