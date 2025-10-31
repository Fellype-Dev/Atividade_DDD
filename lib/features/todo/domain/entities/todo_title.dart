// Value Object: TodoTitle
class TodoTitle {
  final String value;

  const TodoTitle._(this.value);

  factory TodoTitle.create(String title) {
    final trimmedTitle = title.trim();
    
    if (trimmedTitle.isEmpty) {
      throw ArgumentError('O título não pode estar vazio');
    }
    
    if (trimmedTitle.length > 50) {
      throw ArgumentError('O título não pode ter mais de 50 caracteres');
    }
    
    return TodoTitle._(trimmedTitle);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TodoTitle && 
      runtimeType == other.runtimeType &&
      value == other.value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}