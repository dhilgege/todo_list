import 'package:equatable/equatable.dart';

abstract class TodoEvent extends Equatable {
  const TodoEvent();

  @override
  List<Object?> get props => [];
}

class LoadTodos extends TodoEvent {}

class AddTodo extends TodoEvent {
  final String title;
  final String? description;

  const AddTodo({required this.title, this.description});

  @override
  List<Object?> get props => [title, description];
}

class ToggleTodo extends TodoEvent {
  final String id;
  final bool isCompleted;

  const ToggleTodo({required this.id, required this.isCompleted});

  @override
  List<Object?> get props => [id, isCompleted];
}

class RemoveTodo extends TodoEvent {
  final String id;

  const RemoveTodo({required this.id});

  @override
  List<Object?> get props => [id];
}
