import '../entities/todo_entity.dart';

abstract class TodoRepository {
  Future<List<TodoEntity>> getTodos();
  Future<TodoEntity> createTodo(String title, String? description);
  Future<TodoEntity> updateTodo(
    String id, {
    String? title,
    String? description,
    bool? isCompleted,
  });
  Future<void> deleteTodo(String id);
}
