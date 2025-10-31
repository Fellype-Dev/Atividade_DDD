import 'todo_title.dart';

// Entidade: Todo
class Todo {
  final String id;
  final TodoTitle title;
  final bool isCompleted;

  const Todo({
    required this.id,
    required this.title,
    required this.isCompleted,
  });

  // Método para criar uma nova instância com alterações
  Todo copyWith({
    String? id,
    TodoTitle? title,
    bool? isCompleted,
  }) {
    return Todo(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  // Método para marcar/desmarcar como concluído
  Todo toggleCompleted() {
    return copyWith(isCompleted: !isCompleted);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Todo &&
      runtimeType == other.runtimeType &&
      id == other.id &&
      title == other.title &&
      isCompleted == other.isCompleted;

  @override
  int get hashCode => id.hashCode ^ title.hashCode ^ isCompleted.hashCode;

  @override
  String toString() => 'Todo(id: $id, title: $title, isCompleted: $isCompleted)';
}