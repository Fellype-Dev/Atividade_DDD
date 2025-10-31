import '../../domain/entities/todo.dart';
import '../../domain/repositories/i_todo_repository.dart';
import '../datasources/todo_local_datasource.dart';

// Implementação do Repositório
class TodoRepositoryImpl implements ITodoRepository {
  final TodoLocalDataSource dataSource;

  TodoRepositoryImpl(this.dataSource);

  @override
  Future<List<Todo>> getTodos() async {
    return await dataSource.getTodos();
  }

  @override
  Future<void> saveTodo(Todo todo) async {
    await dataSource.saveTodo(todo);
  }

  @override
  Future<void> updateTodo(Todo todo) async {
    await dataSource.updateTodo(todo);
  }
}