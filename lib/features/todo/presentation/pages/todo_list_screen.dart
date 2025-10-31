import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../notifiers/todo_notifier.dart';

// UI Refatorada: TodoListScreen como StatelessWidget
class TodoListScreen extends StatelessWidget {
  const TodoListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Minhas Tarefas (DDD Refatorado)'),
      ),
      body: Consumer<TodoNotifier>(
        builder: (context, todoNotifier, child) {
          if (todoNotifier.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return Column(
            children: [
              _buildAddTodoSection(context, todoNotifier),
              _buildErrorMessage(todoNotifier),
              _buildTodoList(todoNotifier),
            ],
          );
        },
      ),
    );
  }

  Widget _buildAddTodoSection(BuildContext context, TodoNotifier todoNotifier) {
    final controller = TextEditingController();

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              decoration: const InputDecoration(labelText: 'Nova Tarefa'),
              onSubmitted: (value) => _addTodo(context, todoNotifier, controller),
            ),
          ),
          ElevatedButton(
            onPressed: () => _addTodo(context, todoNotifier, controller),
            child: const Text('Adicionar'),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorMessage(TodoNotifier todoNotifier) {
    if (todoNotifier.errorMessage == null) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 8.0),
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: Colors.red[100],
        borderRadius: BorderRadius.circular(4.0),
      ),
      child: Text(
        todoNotifier.errorMessage!,
        style: const TextStyle(color: Colors.red),
      ),
    );
  }

  Widget _buildTodoList(TodoNotifier todoNotifier) {
    return Expanded(
      child: ListView.builder(
        itemCount: todoNotifier.todos.length,
        itemBuilder: (context, index) {
          final todo = todoNotifier.todos[index];
          return ListTile(
            title: Text(
              todo.title.value,
              style: TextStyle(
                decoration: todo.isCompleted ? TextDecoration.lineThrough : null,
              ),
            ),
            trailing: Checkbox(
              value: todo.isCompleted,
              onChanged: (_) => todoNotifier.toggleTodoStatus(todo),
            ),
          );
        },
      ),
    );
  }

  void _addTodo(BuildContext context, TodoNotifier todoNotifier, TextEditingController controller) {
    final title = controller.text.trim();
    if (title.isNotEmpty) {
      todoNotifier.addTodo(title);
      controller.clear();
    }
  }
}