import 'features/todo/data/datasources/todo_local_datasource.dart';
import 'features/todo/data/repositories/todo_repository_impl.dart';
import 'features/todo/domain/repositories/i_todo_repository.dart';
import 'features/todo/domain/usecases/add_todo.dart';
import 'features/todo/domain/usecases/get_todos.dart';
import 'features/todo/domain/usecases/toggle_todo_status.dart';
import 'features/todo/presentation/notifiers/todo_notifier.dart';

// Configuração de Dependências
class DependencyInjection {
  static TodoNotifier createTodoNotifier() {
    // Data Layer
    final dataSource = TodoLocalDataSource();
    final ITodoRepository repository = TodoRepositoryImpl(dataSource);
    
    // Domain Layer (Use Cases)
    final getTodos = GetTodos(repository);
    final addTodo = AddTodo(repository);
    final toggleTodoStatus = ToggleTodoStatus(repository);
    
    // Presentation Layer
    return TodoNotifier(
      getTodos: getTodos,
      addTodo: addTodo,
      toggleTodoStatus: toggleTodoStatus,
    );
  }
}