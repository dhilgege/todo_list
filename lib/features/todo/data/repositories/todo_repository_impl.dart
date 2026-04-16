import '../../domain/entities/todo_entity.dart';
import '../../domain/repositories/todo_repository.dart';
import '../datasources/todo_remote_datasource.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoRemoteDataSource remoteDataSource;

  TodoRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<TodoEntity>> getTodos() async {
    return await remoteDataSource.getTodos();
  }

  @override
  Future<TodoEntity> createTodo(String title, String? description) async {
    return await remoteDataSource.createTodo(title, description);
  }

  @override
  Future<TodoEntity> updateTodo(
    String id, {
    String? title,
    String? description,
    bool? isCompleted,
  }) async {
    return await remoteDataSource.updateTodo(
      id,
      title: title,
      description: description,
      isCompleted: isCompleted,
    );
  }

  @override
  Future<void> deleteTodo(String id) async {
    return await remoteDataSource.deleteTodo(id);
  }
}
