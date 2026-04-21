import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:demo/lab11/repositories/task_repository.dart';
import 'package:demo/lab11/screens/task_list_screen.dart';

void main() {
  group('TaskListScreen Widget Tests', () {
    late TaskRepository repository;

    setUp(() {
      repository = TaskRepository();
    });

    Widget createWidgetUnderTest() {
      return MaterialApp(
        home: TaskListScreen(repository: repository),
      );
    }

    testWidgets('Empty State displays correct text', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      expect(find.text('No tasks yet. Add one!'), findsOneWidget);
    });

    testWidgets('Add Task updates UI', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      // Enter text
      await tester.enterText(find.byType(TextField), 'New Task');
      
      // Tap add
      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();

      // Verify UI updates
      expect(find.text('New Task'), findsOneWidget);
      expect(find.text('No tasks yet. Add one!'), findsNothing);
    });

    testWidgets('Multiple Tasks appear in the list', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      // Add first task
      await tester.enterText(find.byType(TextField), 'Task 1');
      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();

      // Add second task
      await tester.enterText(find.byType(TextField), 'Task 2');
      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();

      // Verify both are visible
      expect(find.text('Task 1'), findsOneWidget);
      expect(find.text('Task 2'), findsOneWidget);
    });
  });
}
