import 'package:flutter_test/flutter_test.dart';
import 'package:demo/lab11/models/task_model.dart';
import 'package:demo/lab11/repositories/task_repository.dart';

void main() {
  group('Task Repository Tests', () {
    late TaskRepository repository;

    setUp(() {
      repository = TaskRepository();
    });

    test('addTask() adds a task to the list', () {
      // Arrange
      final task = Task(id: '1', title: 'Task 1');

      // Act
      repository.addTask(task);

      // Assert
      expect(repository.tasks.length, 1);
      expect(repository.tasks.first.title, 'Task 1');
    });

    test('deleteTask() removes a task from the list', () {
      // Arrange
      final task = Task(id: '1', title: 'Task 1');
      repository.addTask(task);

      // Act
      repository.deleteTask('1');

      // Assert
      expect(repository.tasks.length, 0);
    });

    test('updateTask() updates a task in the list', () {
      // Arrange
      final task = Task(id: '1', title: 'Task 1');
      repository.addTask(task);
      final updatedTask = Task(id: '1', title: 'Updated Task 1', completed: true);

      // Act
      repository.updateTask(updatedTask);

      // Assert
      expect(repository.tasks.first.title, 'Updated Task 1');
      expect(repository.tasks.first.completed, true);
    });
  });
}
