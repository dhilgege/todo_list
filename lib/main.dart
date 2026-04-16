import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/network/api_client.dart';
import 'features/todo/data/datasources/todo_remote_datasource.dart';
import 'features/todo/data/repositories/todo_repository_impl.dart';
import 'features/todo/domain/usecases/get_todos.dart';
import 'features/todo/domain/usecases/create_todo.dart';
import 'features/todo/domain/usecases/update_todo.dart';
import 'features/todo/domain/usecases/delete_todo.dart';
import 'features/todo/presentation/bloc/todo_bloc.dart';
import 'features/todo/presentation/bloc/todo_event.dart';
import 'features/todo/presentation/pages/todo_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final apiClient = ApiClient(baseUrl: 'http://127.0.0.1:8001');
    final remoteDataSource = TodoRemoteDataSourceImpl(apiClient: apiClient);
    final repository = TodoRepositoryImpl(remoteDataSource: remoteDataSource);

    return BlocProvider(
      create: (context) => TodoBloc(
        getTodos: GetTodos(repository),
        createTodo: CreateTodo(repository),
        updateTodo: UpdateTodo(repository),
        deleteTodo: DeleteTodo(repository),
      )..add(LoadTodos()),
      child: MaterialApp(
        title: 'Todo List',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const TodoPage(),
      ),
    );
  }
}
