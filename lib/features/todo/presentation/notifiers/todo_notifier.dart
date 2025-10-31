import 'package:flutter/foundation.dart';
import '../../domain/entities/todo.dart';
import '../../domain/usecases/get_todos.dart';
import '../../domain/usecases/add_todo.dart';
import '../../domain/usecases/toggle_todo_status.dart';

// Gerenciamento de Estado: TodoNotifier
class TodoNotifier extends ChangeNotifier {
  final GetTodos _getTodos;
  final AddTodo _addTodo;
  final ToggleTodoStatus _toggleTodoStatus;

  List<Todo> _todos = [];
  bool _isLoading = false;
  String? _errorMessage;

  TodoNotifier({
    required GetTodos getTodos,
    required AddTodo addTodo,
    required ToggleTodoStatus toggleTodoStatus,
  })  : _getTodos = getTodos,
        _addTodo = addTodo,
        _toggleTodoStatus = toggleTodoStatus;

  // Getters
  List<Todo> get todos => _todos;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Carregar todas as tarefas
  Future<void> loadTodos() async {
    _setLoading(true);
    _clearError();

    try {
      _todos = await _getTodos();
      notifyListeners();
    } catch (e) {
      _setError('Erro ao carregar as tarefas: $e');
    } finally {
      _setLoading(false);
    }
  }

  // Adicionar nova tarefa
  Future<void> addTodo(String title) async {
    _clearError();

    try {
      await _addTodo(title);
      await loadTodos(); // Recarrega a lista
    } catch (e) {
      _setError(e.toString());
    }
  }

  // Alternar status da tarefa
  Future<void> toggleTodoStatus(Todo todo) async {
    _clearError();

    try {
      await _toggleTodoStatus(todo);
      await loadTodos(); // Recarrega a lista
    } catch (e) {
      _setError('Erro ao atualizar a tarefa: $e');
    }
  }

  // Métodos privados
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _errorMessage = error;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}