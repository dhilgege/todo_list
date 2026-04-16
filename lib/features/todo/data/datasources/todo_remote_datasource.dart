import '../../../../core/network/api_client.dart';
import '../models/todo_model.dart';

abstract class TodoRemoteDataSource {
  Future<List<TodoModel>> getTodos();
  Future<TodoModel> createTodo(String title, String? description);
  Future<TodoModel> updateTodo(
    String id, {
    String? title,
    String? description,
    bool? isCompleted,
  });
  Future<void> deleteTodo(String id);
}

class TodoRemoteDataSourceImpl implements TodoRemoteDataSource {
  final ApiClient apiClient;

  TodoRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<TodoModel>> getTodos() async {
    final response = await apiClient.get('/api/todos');
    final List<dynamic> data = response['data'];
    return data.map((json) => TodoModel.fromJson(json)).toList();
  }

  @override
  Future<TodoModel> createTodo(String title, String? description) async {
    final response = await apiClient.post('/api/todos', {
      'title': title,
      'description': description,
    });
    return TodoModel.fromJson(response['data']);
  }

  @override
  Future<TodoModel> updateTodo(
    String id, {
    String? title,
    String? description,
    bool? isCompleted,
  }) async {
    final Map<String, dynamic> body = {};
    if (title != null) body['title'] = title;
    if (description != null) body['description'] = description;
    if (isCompleted != null) body['is_completed'] = isCompleted;

    final response = await apiClient.put('/api/todos/$id', body);
    return TodoModel.fromJson(response['data']);
  }

  @override
  Future<void> deleteTodo(String id) async {
    await apiClient.delete('/api/todos/$id');
  }
}
