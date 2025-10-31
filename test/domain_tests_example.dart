import 'package:flutter_test/flutter_test.dart';
import 'package:ddd/features/todo/domain/entities/todo_title.dart';
import 'package:ddd/features/todo/domain/entities/todo.dart';

void main() {
  group('TodoTitle Value Object Tests', () {
    test('should create valid TodoTitle when title is not empty and under 50 chars', () {
      // Arrange
      const validTitle = 'Estudar Flutter';

      // Act
      final todoTitle = TodoTitle.create(validTitle);

      // Assert
      expect(todoTitle.value, equals(validTitle));
    });

    test('should throw error when title is empty', () {
      // Arrange
      const emptyTitle = '';

      // Act & Assert
      expect(() => TodoTitle.create(emptyTitle), throwsArgumentError);
    });

    test('should throw error when title has more than 50 characters', () {
      // Arrange
      const longTitle = 'Esta é uma tarefa muito longa que excede o limite de cinquenta caracteres';

      // Act & Assert
      expect(() => TodoTitle.create(longTitle), throwsArgumentError);
    });

    test('should trim whitespace from title', () {
      // Arrange
      const titleWithSpaces = '  Estudar DDD  ';

      // Act
      final todoTitle = TodoTitle.create(titleWithSpaces);

      // Assert
      expect(todoTitle.value, equals('Estudar DDD'));
    });
  });

  group('Todo Entity Tests', () {
    test('should create todo with correct properties', () {
      // Arrange
      final title = TodoTitle.create('Test todo');
      
      // Act
      final todo = Todo(
        id: '1',
        title: title,
        isCompleted: false,
      );

      // Assert
      expect(todo.id, equals('1'));
      expect(todo.title.value, equals('Test todo'));
      expect(todo.isCompleted, isFalse);
    });

    test('should toggle completion status', () {
      // Arrange
      final title = TodoTitle.create('Test todo');
      final todo = Todo(
        id: '1',
        title: title,
        isCompleted: false,
      );

      // Act
      final toggledTodo = todo.toggleCompleted();

      // Assert
      expect(toggledTodo.isCompleted, isTrue);
      expect(toggledTodo.id, equals(todo.id));
      expect(toggledTodo.title, equals(todo.title));
    });

    test('should create copy with new values', () {
      // Arrange
      final originalTitle = TodoTitle.create('Original');
      final newTitle = TodoTitle.create('Updated');
      final todo = Todo(
        id: '1',
        title: originalTitle,
        isCompleted: false,
      );

      // Act
      final updatedTodo = todo.copyWith(
        title: newTitle,
        isCompleted: true,
      );

      // Assert
      expect(updatedTodo.id, equals('1'));
      expect(updatedTodo.title.value, equals('Updated'));
      expect(updatedTodo.isCompleted, isTrue);
    });
  });
}

// EXEMPLO DE TESTE PARA USE CASE (comentado para não quebrar a build)
/*
import 'package:mockito/mockito.dart';
import 'package:ddd/features/todo/domain/usecases/add_todo.dart';
import 'package:ddd/features/todo/domain/repositories/i_todo_repository.dart';

class MockTodoRepository extends Mock implements ITodoRepository {}

void main() {
  group('AddTodo Use Case Tests', () {
    late AddTodo addTodo;
    late MockTodoRepository mockRepository;

    setUp(() {
      mockRepository = MockTodoRepository();
      addTodo = AddTodo(mockRepository);
    });

    test('should add todo when valid title is provided', () async {
      // Arrange
      const validTitle = 'Study DDD';

      // Act
      await addTodo(validTitle);

      // Assert
      verify(mockRepository.saveTodo(any)).called(1);
    });

    test('should throw error when invalid title is provided', () async {
      // Arrange
      const invalidTitle = '';

      // Act & Assert
      expect(() => addTodo(invalidTitle), throwsArgumentError);
    });
  });
}
*/