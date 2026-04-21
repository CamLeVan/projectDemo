import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:demo/lab11/models/task_model.dart';
import 'package:demo/lab11/repositories/task_repository.dart';
import 'package:demo/lab11/screens/task_list_screen.dart';

void main() {
  testWidgets('Navigation from TaskList to TaskDetail Screen', (WidgetTester tester) async {
    // Arrange: Seed repository
    final repository = TaskRepository();
    repository.addTask(Task(id: '1', title: 'Seeded Task'));

    await tester.pumpWidget(MaterialApp(
      home: TaskListScreen(repository: repository),
    ));

    // Act: Tap seeded task
    await tester.tap(find.text('Seeded Task'));
    await tester.pumpAndSettle(); // Wait for navigation transition

    // Assert: Validate navigation to TaskDetailScreen
    expect(find.text('Task Detail'), findsOneWidget); // AppBar title
    expect(find.byKey(const Key('detailTitleField')), findsOneWidget); // TextField
  });
}
