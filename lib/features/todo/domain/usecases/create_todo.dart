import '../entities/todo_entity.dart';
import '../repositories/todo_repository.dart';

class CreateTodo {
  final TodoRepository repository;

  CreateTodo(this.repository);

  Future<TodoEntity> call(String title, String? description) async {
    return await repository.createTodo(title, description);
  }
}
