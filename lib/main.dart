import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dependency_injection.dart';
import 'features/todo/presentation/pages/todo_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) {
        final notifier = DependencyInjection.createTodoNotifier();
        // Carrega os todos iniciais
        notifier.loadTodos();
        return notifier;
      },
      child: const MaterialApp(
        title: 'DDD Refactor Challenge',
        home: TodoListScreen(),
      ),
    );
  }
}
