import '../entities/todo.dart';
import '../entities/todo_title.dart';
import '../repositories/i_todo_repository.dart';

// Caso de Uso: Adicionar nova tarefa
class AddTodo {
  final ITodoRepository repository;

  AddTodo(this.repository);

  Future<void> call(String titleText) async {
    // Validação através do Value Object
    final title = TodoTitle.create(titleText);
    
    // Gerar ID único (em uma aplicação real, seria mais robusto)
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    
    final todo = Todo(
      id: id,
      title: title,
      isCompleted: false,
    );

    await repository.saveTodo(todo);
  }
}