import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/todo_bloc.dart';
import '../../bloc/todo_event.dart';
import '../../data/models/todo_model.dart';
import '../screens/add_edit_todo_screen.dart';

class TodoTile extends StatelessWidget {
  final Todo todo;

  const TodoTile({super.key, required this.todo});

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Task'),
        content: const Text('Are you sure you want to delete this task?'),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            onPressed: () {
              context.read<TodoBloc>().add(DeleteTodo(todo.id));
              Navigator.pop(context);
            },
            child: const Text('No', style: TextStyle(color: Colors.white)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              context.read<TodoBloc>().add(DeleteTodo(todo.id));
              Navigator.pop(context);
            },
            child: const Text('Yes', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        todo.todo,
        style: TextStyle(color: todo.completed ? Colors.green : Colors.black),
      ),
      leading: Checkbox(
        activeColor: Colors.blue,
        checkColor: Colors.white,
        value: todo.completed,
        onChanged: (v) {
          context.read<TodoBloc>().add(
            UpdateTodo(Todo(id: todo.id, todo: todo.todo, completed: v!)),
          );
        },
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => BlocProvider.value(
              value: context.read<TodoBloc>(),
              child: AddEditTodoScreen(todo: todo),
            ),
          ),
        );
      },
      trailing: IconButton(
        icon: const Icon(Icons.delete, color: Colors.red),
        onPressed: () => _showDeleteDialog(context),
      ),
    );
  }
}
