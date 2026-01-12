import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:todo_app/core/config/app_config.dart';

import '../models/todo_model.dart';

class TodoApiService {
  String get baseUrl => '${AppConfig.instance.baseUrl}/todos';

  Future<List<Todo>> fetchTodos() async {
    final res = await http.get(Uri.parse(baseUrl));
    final data = json.decode(res.body);
    return (data['todos'] as List).map((e) => Todo.fromJson(e)).toList();
  }

  Future<Todo> addTodo(String title) async {
    final res = await http.post(
      Uri.parse('$baseUrl/add'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'todo': title, 'completed': false, 'userId': 1}),
    );
    return Todo.fromJson(json.decode(res.body));
  }

  Future<Todo> updateTodo(Todo todo) async {
    final res = await http.put(
      Uri.parse('$baseUrl/${todo.id}'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'todo': todo.todo,
        'completed': todo.completed ? 1 : 0,
      }),
    );
    return Todo.fromJson(json.decode(res.body));
  }

  Future<void> deleteTodo(int id) async {
    await http.delete(Uri.parse('$baseUrl/$id'));
  }
}
