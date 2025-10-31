import '../entities/todo.dart';
import '../repositories/i_todo_repository.dart';

// Caso de Uso: Alternar status da tarefa
class ToggleTodoStatus {
  final ITodoRepository repository;

  ToggleTodoStatus(this.repository);

  Future<void> call(Todo todo) async {
    final updatedTodo = todo.toggleCompleted();
    await repository.updateTodo(updatedTodo);
  }
}