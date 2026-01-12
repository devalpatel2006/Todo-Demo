import 'package:sqflite/sqflite.dart';
import 'package:todo_app/core/database/app_database.dart';

import '../models/todo_model.dart';

class TodoLocalService {
  final dbProvider = AppDatabase.instance;

  Future<List<Todo>> getTodos() async {
    final db = await dbProvider.database;
    final res = await db.query('todos');
    return res.map((e) => Todo.fromDb(e)).toList();
  }

  Future<void> saveTodos(List<Todo> todos) async {
    final db = await dbProvider.database;
    await db.delete('todos');
    for (var todo in todos) {
      await db.insert(
        'todos',
        todo.toJson(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
  }

  Future<void> addTodo(Todo todo) async {
    final db = await dbProvider.database;
    await db.insert(
      'todos',
      todo.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> updateTodo(Todo todo) async {
    final db = await dbProvider.database;
    await db.update(
      'todos',
      todo.toJson(),
      where: 'id = ?',
      whereArgs: [todo.id],
    );
  }

  Future<void> deleteTodo(int id) async {
    final db = await dbProvider.database;
    await db.delete('todos', where: 'id = ?', whereArgs: [id]);
  }
}
