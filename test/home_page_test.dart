import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:flutter_app/screens/home_page.dart';
import 'package:flutter_app/models/employee.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    // ✅ Use a local directory for testing Hive (no plugins)
    final testDir = Directory.systemTemp.createTempSync();
    Hive.init(testDir.path);

    Hive.registerAdapter(EmployeeAdapter());
    await Hive.openBox<Employee>('employeesBox');
  });

  testWidgets('HomePage loads and displays UI elements', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomePage()));

    // ✅ Check for title
    expect(find.text('Employee Directory'), findsOneWidget);

    // ✅ Check for FAB (Add)
    expect(find.byKey(const Key('fabAdd')), findsOneWidget);

    // ✅ Check for search bar
    expect(find.byType(TextField), findsOneWidget);
  });
}
