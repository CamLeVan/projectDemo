import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:demo/lab11/repositories/task_repository.dart';
import 'package:demo/lab11/screens/task_list_screen.dart';

void main() {
  testWidgets('Full flow integration test: Add, Edit, Save', (WidgetTester tester) async {
    final repository = TaskRepository();

    await tester.pumpWidget(MaterialApp(
      home: TaskListScreen(repository: repository),
    ));

    // Step 1: Add "Original title"
    await tester.enterText(find.byType(TextField), 'Original title');
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify task is added
    expect(find.text('Original title'), findsOneWidget);

    // Step 2: Tap task to open detail
    await tester.tap(find.text('Original title'));
    await tester.pumpAndSettle();

    // Verify detail screen is opened
    expect(find.text('Task Detail'), findsOneWidget);

    // Step 3: Edit "Updated title"
    await tester.enterText(find.byKey(const Key('detailTitleField')), 'Updated title');

    // Step 4: Save
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    // Step 5: Verify updated title appears in list
    expect(find.text('Updated title'), findsOneWidget);
    expect(find.text('Original title'), findsNothing);
  });
}
