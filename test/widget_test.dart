import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:taskflow/main.dart';

void main() {
  Widget buildApp() {
    return ChangeNotifierProvider(
      create: (_) => TaskProvider(),
      child: const TaskFlowApp(),
    );
  }

  testWidgets('Shows empty state when there are no tasks',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildApp());

    expect(find.text('No tasks yet'), findsOneWidget);
  });

  testWidgets('Can add a task', (WidgetTester tester) async {
    await tester.pumpWidget(buildApp());

    // Open the add-task form.
    await tester.tap(find.text('Add task'));
    await tester.pumpAndSettle();

    // Fill in the title.
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Example: Finish Flutter assignment'),
      'Buy groceries',
    );

    // Save the task.
    await tester.tap(find.text('Create task'));
    await tester.pumpAndSettle();

    expect(find.text('Buy groceries'), findsOneWidget);
  });
}
