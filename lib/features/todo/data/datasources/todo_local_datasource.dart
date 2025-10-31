import '../../domain/entities/todo.dart';
import '../../domain/entities/todo_title.dart';

// Data Source Local: Simula o acesso a dados
class TodoLocalDataSource {
  static final List<Todo> _todos = [
    Todo(
      id: '1',
      title: TodoTitle.create('Comprar leite'),
      isCompleted: false,
    ),
    Todo(
      id: '2',
      title: TodoTitle.create('Estudar DDD'),
      isCompleted: true,
    ),
  ];

  Future<List<Todo>> getTodos() async {
    // Simula delay de rede/I/O
    await Future.delayed(const Duration(milliseconds: 100));
    return List.from(_todos);
  }

  Future<void> saveTodo(Todo todo) async {
    // Simula delay de rede/I/O
    await Future.delayed(const Duration(milliseconds: 100));
    _todos.add(todo);
  }

  Future<void> updateTodo(Todo updatedTodo) async {
    // Simula delay de rede/I/O
    await Future.delayed(const Duration(milliseconds: 100));
    
    final index = _todos.indexWhere((todo) => todo.id == updatedTodo.id);
    if (index != -1) {
      _todos[index] = updatedTodo;
    }
  }
}