import 'package:flutter_test/flutter_test.dart';
import 'package:demo/lab11/models/task_model.dart';

void main() {
  group('Task Model Tests', () {
    test('Default completed value should be false', () {
      // Arrange
      final task = Task(id: '1', title: 'Test Task');

      // Assert
      expect(task.completed, false);
    });

    test('toggle() switches completed value properly', () {
      // Arrange
      final task = Task(id: '1', title: 'Test Task');

      // Act
      task.toggle();

      // Assert
      expect(task.completed, true);

      // Act again
      task.toggle();

      // Assert again
      expect(task.completed, false);
    });
  });
}
