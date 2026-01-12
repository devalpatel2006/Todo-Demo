import 'package:todo_app/features/todo/data/models/todo_model.dart';

abstract class TodoState {}

class TodoInitial extends TodoState {}

class TodoLoading extends TodoState {}

class TodoLoaded extends TodoState {
  final List<Todo> todos;
  final String? message;
  TodoLoaded(this.todos, {this.message});
}

class TodoError extends TodoState {
  final String message;
  TodoError(this.message);
}
