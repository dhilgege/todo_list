import '../entities/todo_entity.dart';
import '../repositories/todo_repository.dart';

class UpdateTodo {
  final TodoRepository repository;

  UpdateTodo(this.repository);

  Future<TodoEntity> call(
    String id, {
    String? title,
    String? description,
    bool? isCompleted,
  }) async {
    return await repository.updateTodo(
      id,
      title: title,
      description: description,
      isCompleted: isCompleted,
    );
  }
}
