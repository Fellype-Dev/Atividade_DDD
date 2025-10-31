import '../entities/todo.dart';
import '../repositories/i_todo_repository.dart';

// Caso de Uso: Obter todas as tarefas
class GetTodos {
  final ITodoRepository repository;

  GetTodos(this.repository);

  Future<List<Todo>> call() async {
    return await repository.getTodos();
  }
}