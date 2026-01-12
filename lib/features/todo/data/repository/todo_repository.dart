import 'dart:async';

import '../local/todo_local_service.dart';
import '../models/todo_model.dart';
import '../remote/todo_api_service.dart';

class TodoRepository {
  final TodoApiService api;
  final TodoLocalService local;

  TodoRepository(this.api, this.local);

  Future<List<Todo>> getTodos() async {
    try {
      final todos = await api.fetchTodos();
      await local.saveTodos(todos);
      return todos;
    } catch (_) {
      return await local.getTodos();
    }
  }

  Future<Todo> addTodo(String title) async {
    try {
      final todo = await api.addTodo(title);
      await local.addTodo(todo);
      return todo;
    } catch (_) {
      final offlineTodo = Todo(
        id: DateTime.now().millisecondsSinceEpoch,
        todo: title,
        completed: false,
      );
      await local.addTodo(offlineTodo);
      return offlineTodo;
    }
  }

  Future<Todo> updateTodo(Todo todo) async {
    try {
      final updated = await api.updateTodo(todo);
      await local.updateTodo(updated);
      return updated;
    } catch (_) {
      await local.updateTodo(todo);
      return todo;
    }
  }

  Future<void> deleteTodo(int id) async {
    try {
      await api.deleteTodo(id);
    } catch (_) {}
    await local.deleteTodo(id);
  }
}
